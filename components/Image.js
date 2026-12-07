import NextImage from 'next/image'
import siteMetadata from '@/data/siteMetadata'
import { localImageSource } from '@/lib/image-policy'
import assets from '@/data/image-assets.json'

const animations = new Set(Object.keys(assets).filter((src) => assets[src][2]))

const Image = ({ src, unoptimized, alt = '', ...rest }) => {
  const source = localImageSource(src, siteMetadata.siteUrl)
  const animated = typeof source === 'string' && animations.has(source.split(/[?#]/)[0])
  return <NextImage {...rest} src={source} alt={alt} unoptimized={animated || unoptimized} />
}

export default Image
