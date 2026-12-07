import siteMetadata from '@/data/siteMetadata'
import { localImageSource } from '@/lib/image-policy'
import assets from '@/data/image-assets.json'

// Markdown images already used native img: preserve that zero-transformation path.
const ArticleImage = ({ src, alt = '', width, height, ...rest }) => {
  const source = localImageSource(src, siteMetadata.siteUrl)
  const dimensions = typeof source === 'string' ? assets[source.split(/[?#]/)[0]] : null
  return (
    // eslint-disable-next-line @next/next/no-img-element
    <img
      {...rest}
      src={source}
      alt={alt}
      width={width || dimensions?.[0]}
      height={height || dimensions?.[1]}
      loading="lazy"
      decoding="async"
    />
  )
}

export default ArticleImage
