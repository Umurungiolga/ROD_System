import type { Metadata } from 'next'
import './globals.css'

export const metadata: Metadata = {
  title: 'ROD\'S T COMPANY LTD - Car Rental, Sales & Services',
  description: 'Your premier destination for car rental, buying, and selling. Quality vehicles, transparent pricing, and exceptional service for all your automotive needs.',
  keywords: ['car rental', 'car sales', 'buy car', 'sell car', 'automotive', 'vehicle rental', 'car dealership'],
  authors: [{ name: 'ROD\'S T COMPANY LTD' }],
  creator: 'ROD\'S T COMPANY LTD',
  publisher: 'ROD\'S T COMPANY LTD',
  formatDetection: {
    email: false,
    address: false,
    telephone: false,
  },
  metadataBase: new URL(process.env.NEXT_PUBLIC_SITE_URL || 'http://localhost:3000'),
  alternates: {
    canonical: '/',
  },
  openGraph: {
    title: 'ROD\'S T COMPANY LTD - Car Rental, Sales & Services',
    description: 'Your premier destination for car rental, buying, and selling. Quality vehicles, transparent pricing, and exceptional service.',
    url: '/',
    siteName: 'ROD\'S T COMPANY LTD',
    locale: 'en_US',
    type: 'website',
    images: [
      {
        url: '/og-image.jpg',
        width: 1200,
        height: 630,
        alt: 'ROD\'S T COMPANY LTD - Premium Car Services',
      },
    ],
  },
  twitter: {
    card: 'summary_large_image',
    title: 'ROD\'S T COMPANY LTD - Car Rental, Sales & Services',
    description: 'Your premier destination for car rental, buying, and selling.',
    images: ['/og-image.jpg'],
  },
  robots: {
    index: true,
    follow: true,
    googleBot: {
      index: true,
      follow: true,
      'max-video-preview': -1,
      'max-image-preview': 'large',
      'max-snippet': -1,
    },
  },
  verification: {
    // Add your verification codes here
    // google: 'your-google-verification-code',
    // yandex: 'your-yandex-verification-code',
  },
}

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode
}>) {
  return (
    <html lang="en">
      <head>
        <link rel="icon" href="/favicon.ico" />
        <link rel="apple-touch-icon" href="/apple-touch-icon.png" />
        <link rel="manifest" href="/manifest.json" />
      </head>
      <body>{children}</body>
    </html>
  )
}
