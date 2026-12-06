import { Analytics } from '@vercel/analytics/next'
import type { Metadata, Viewport } from 'next'
import { Nunito_Sans, Outfit } from 'next/font/google'
import { AdminShell } from '@/components/admin/admin-shell'
import { AdminStoreProvider } from '@/components/admin/admin-store'
import './globals.css'

const nunito = Nunito_Sans({ subsets: ['latin'], variable: '--font-nunito' })
const outfit = Outfit({ subsets: ['latin'], variable: '--font-outfit' })

export const metadata: Metadata = {
  title: 'Work Safety — NOUR',
  description:
    'NOUR : formations interactives en santé, sécurité au travail et qualité, avec quiz et certificats.',
  generator: 'v0.app',
}

export const viewport: Viewport = {
  colorScheme: 'light',
  themeColor: '#123f3a',
}

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode
}>) {
  return (
    <html lang="fr" className={`${nunito.variable} ${outfit.variable}`}>
      <body className="antialiased">
        <AdminStoreProvider>
          <AdminShell>{children}</AdminShell>
        </AdminStoreProvider>
        {process.env.NODE_ENV === 'production' && <Analytics />}
      </body>
    </html>
  )
}
