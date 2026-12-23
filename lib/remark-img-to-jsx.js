import { visit } from 'unist-util-visit'
import { imageSize } from 'image-size'
import fs from 'fs'
import path from 'path'
import { ARTICLE_SIZES } from './image-policy'

export default function remarkImgToJsx() {
  return (tree) => {
    visit(tree, 'image', (node) => {
      // Keep remote Markdown images native: do not introduce new optimizer traffic.
      node.data = {
        ...node.data,
        hProperties: { ...node.data?.hProperties, loading: 'lazy', decoding: 'async' },
      }
      if (!node.url.startsWith('/') || node.url.startsWith('//')) return
      const publicDir = path.resolve(process.cwd(), 'public')
      const file = path.resolve(publicDir, `.${node.url}`)
      if (!file.startsWith(`${publicDir}${path.sep}`) || !fs.existsSync(file)) return
      const dimensions = imageSize(fs.readFileSync(file))
      // Inline JSX preserves surrounding text and linked images instead of replacing the paragraph.
      Object.assign(node, {
        type: 'mdxJsxTextElement',
        name: 'Image',
        attributes: [
          { type: 'mdxJsxAttribute', name: 'alt', value: node.alt || '' },
          { type: 'mdxJsxAttribute', name: 'src', value: node.url },
          { type: 'mdxJsxAttribute', name: 'width', value: String(dimensions.width) },
          { type: 'mdxJsxAttribute', name: 'height', value: String(dimensions.height) },
          { type: 'mdxJsxAttribute', name: 'sizes', value: ARTICLE_SIZES },
          ...(node.title ? [{ type: 'mdxJsxAttribute', name: 'title', value: node.title }] : []),
        ],
        children: [],
      })
    })
  }
}
