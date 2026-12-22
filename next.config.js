const withBundleAnalyzer = require('@next/bundle-analyzer')({
  enabled: process.env.ANALYZE === 'true',
})

const ContentSecurityPolicy = `
  default-src 'self';
  script-src 'self' 'unsafe-eval' 'unsafe-inline' giscus.app utteranc.es;
  style-src 'self' 'unsafe-inline';
  img-src * blob: data:;
  media-src 'none';
  connect-src *;
  font-src 'self';
  frame-src giscus.app utteranc.es quantumcybersolutions.com *;
  frame-ancestors 'self' https://www.robotric.org https://robotric.org;
`

const securityHeaders = [
  {
    key: 'Content-Security-Policy',
    value: ContentSecurityPolicy.replace(/\s{2,}/g, ' ').trim(),
  },
  {
    key: 'Referrer-Policy',
    value: 'strict-origin-when-cross-origin',
  },
  // frame-ancestors in the CSP is what modern browsers enforce; it lets robotric.org
  // embed articles (Reading Hub) and refuses every other site. This header is the
  // fallback for old browsers that do not support frame-ancestors.
  {
    key: 'X-Frame-Options',
    value: 'SAMEORIGIN',
  },
  {
    key: 'X-Content-Type-Options',
    value: 'nosniff',
  },
  {
    key: 'X-DNS-Prefetch-Control',
    value: 'on',
  },
  {
    key: 'Strict-Transport-Security',
    value: 'max-age=63072000; includeSubDomains; preload',
  },
  {
    key: 'Permissions-Policy',
    value: 'camera=(), microphone=(), geolocation=(), interest-cohort=()',
  },
]

module.exports = withBundleAnalyzer({
  reactStrictMode: true,
  // Bound concurrent MDX compilation memory on CI and Vercel.
  experimental: { cpus: 2, staticGenerationMaxConcurrency: 1 },
  pageExtensions: ['js', 'jsx', 'md', 'mdx'],
  // MDX reads image dimensions only while generating static pages.
  // Serve public artwork as static assets instead of copying it into each function.
  outputFileTracingExcludes: {
    '/**': ['./public/**/*.{png,jpg,jpeg,gif,webp,avif,bmp,tif,tiff,ico}'],
  },

  images: {
    // Stable article artwork: version the source filename when replacing an image.
    minimumCacheTTL: 2678400, // 31 days
    formats: ['image/webp'],
    // Modern configuration - replaces deprecated "domains"
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'github.com',
        pathname: '/user-attachments/assets/**',
      },
      {
        protocol: 'https',
        hostname: '**.quantumcybersolutions.com',
      },
      {
        protocol: 'https',
        hostname: '**.ericdequevedo.com',
      },
      {
        protocol: 'https',
        hostname: '**.rics-notebook.com',
      },
      {
        protocol: 'https',
        hostname: '**.vercel.app',
      },
      {
        protocol: 'https',
        hostname: '**.robotric.org',
      },
      {
        protocol: 'https',
        hostname: '**.bev.cool',
      },
      {
        protocol: 'https',
        hostname: '**.leopiolet.com',
      },
      {
        protocol: 'https',
        hostname: '**.cdqcs.com',
      },
      {
        protocol: 'https',
        hostname: 'quantumcybersolutions.com',
      },
      {
        protocol: 'https',
        hostname: 'ericdequevedo.com',
      },
      {
        protocol: 'https',
        hostname: 'rics-notebook.com',
      },
      {
        protocol: 'https',
        hostname: 'robotric.org',
      },
      {
        protocol: 'https',
        hostname: 'bev.cool',
      },
      {
        protocol: 'https',
        hostname: 'leopiolet.com',
      },
      {
        protocol: 'https',
        hostname: 'cdqcs.com',
      },
    ],

    // Disable static image optimization for faster builds
    unoptimized: process.env.NODE_ENV === 'development',
  },
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: securityHeaders,
      },
      // These exact upstream bytes are pinned and verified; change the version
      // path when upgrading so browsers can safely reuse them for a year.
      ...['maplibre-gl-csp.js', 'maplibre-gl-csp-worker.js', 'maplibre-gl.css'].map((file) => ({
        source: `/vendor/maplibre/4.7.1/${file}`,
        headers: [{ key: 'Cache-Control', value: 'public, max-age=31536000, immutable' }],
      })),
    ]
  },
  webpack: (config, { dev, isServer }) => {
    config.module.rules.push({
      test: /\.svg$/,
      use: ['@svgr/webpack'],
    })

    if (!dev && !isServer) {
      Object.assign(config.resolve.alias, {
        'react/jsx-runtime': 'preact/compat/jsx-runtime',
        react: 'preact/compat',
        'react-dom/test-utils': 'preact/test-utils',
        'react-dom': 'preact/compat',
      })
    }

    return config
  },
  // Speed up builds
  compiler: {
    removeConsole: process.env.NODE_ENV === 'production',
  },
})
