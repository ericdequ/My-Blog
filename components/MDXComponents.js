/* eslint-disable react/display-name */
import { useMemo } from 'react'
import { getMDXComponent } from 'mdx-bundler/client'
import Image from './Image'
import ArticleImage from './ArticleImage'
import CustomLink from './Link'
import TOCInline from './TOCInline'
import Pre from './Pre'
import ResponsiveIframe from './ResponsiveIframe'
import LeanProof from './LeanProof'

export const MDXComponents = {
  Image,
  img: ArticleImage,
  TOCInline,
  LeanProof,
  a: CustomLink,
  ResponsiveIframe,
  iframe: ResponsiveIframe,
  pre: Pre,
  wrapper: ({ components, layout, ...rest }) => {
    const Layout = require(`../layouts/${layout}`).default
    return (
      <div className="overflow-x-hidden overflow-y-hidden">
        <Layout {...rest} />
      </div>
    )
  },
}

export const MDXLayoutRenderer = ({ layout, mdxSource, ...rest }) => {
  const MDXLayout = useMemo(() => getMDXComponent(mdxSource), [mdxSource])
  return (
    <div>
      {/* MDX is a memoized runtime component from trusted, precompiled article source. */}
      {/* eslint-disable-next-line react-hooks/static-components */}
      <MDXLayout layout={layout} components={MDXComponents} {...rest} />
    </div>
  )
}
