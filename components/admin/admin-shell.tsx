'use client'

import Image from 'next/image'
import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { Bell, BookOpen, Building2, LayoutGrid, Plus, ShieldCheck, Users } from 'lucide-react'
import { cn } from '@/lib/utils'
import { AddCompanyDialog } from './add-company-dialog'
import { useAdminStore } from './admin-store'

const NAV = [
  { href: '/', label: 'Vue globale', icon: LayoutGrid },
  { href: '/societes', label: 'Sociétés', icon: Building2 },
  { href: '/participants', label: 'Participants', icon: Users },
  { href: '/cours', label: 'Cours', icon: BookOpen },
  { href: '/certificats', label: 'Certificats', icon: ShieldCheck },
]

export function AdminShell({ children }: { children: React.ReactNode }) {
  const pathname = usePathname()
  const { setDialogOpen } = useAdminStore()
  const current = NAV.find((n) => n.href === pathname) ?? NAV[0]

  if (pathname === '/login') return <>{children}</>

  return (
    <div className="flex min-h-dvh">
      <aside className="sticky top-0 hidden h-dvh w-72 shrink-0 flex-col border-r bg-card lg:flex">
        <div className="flex h-24 items-center justify-center border-b px-6">
          <Image
            src="/nour-logo.png"
            alt="NOUR"
            width={180}
            height={96}
            className="h-20 w-auto object-contain"
            priority
          />
        </div>
        <nav aria-label="Navigation principale" className="flex flex-1 flex-col gap-2 p-3">
          <p className="px-4 pt-4 pb-2 text-xs font-bold tracking-[0.2em] text-muted-foreground uppercase">
            Navigation
          </p>
          {NAV.map(({ href, label, icon: Icon }) => {
            const active = pathname === href
            return (
              <Link
                key={href}
                href={href}
                aria-current={active ? 'page' : undefined}
                className={cn(
                  'flex items-center gap-4 rounded-xl px-5 py-4 text-base transition-colors',
                  active
                    ? 'bg-mint font-semibold text-foreground'
                    : 'text-foreground/80 hover:bg-secondary',
                )}
              >
                <Icon className={cn('size-5', active && 'text-primary')} aria-hidden />
                {label}
              </Link>
            )
          })}
        </nav>
        <div className="flex items-center gap-2 px-5 py-6 text-sm text-muted-foreground">
          <span className="size-2 rounded-full bg-brand" aria-hidden />
          Plateforme opérationnelle
        </div>
      </aside>

      <div className="flex min-w-0 flex-1 flex-col">
        <header className="sticky top-0 z-30 flex h-24 items-center justify-between gap-4 border-b bg-card/95 px-4 backdrop-blur sm:px-10">
          <nav aria-label="Fil d'Ariane" className="flex items-center gap-3 text-sm sm:text-base">
            <span className="hidden text-muted-foreground sm:inline">Administration</span>
            <span className="hidden text-muted-foreground sm:inline" aria-hidden>
              /
            </span>
            <span className="font-bold">{current.label}</span>
          </nav>
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={() => setDialogOpen(true)}
              className="flex h-12 items-center gap-2 rounded-xl border bg-card px-4 font-bold transition-colors hover:bg-secondary sm:px-5"
            >
              <Plus className="size-5" aria-hidden />
              <span className="hidden sm:inline">Ajouter une société</span>
              <span className="sr-only sm:hidden">Ajouter une société</span>
            </button>
            <button
              type="button"
              className="relative flex size-12 items-center justify-center rounded-xl border bg-card hover:bg-secondary"
              aria-label="Notifications (nouvelles)"
            >
              <Bell className="size-5" aria-hidden />
              <span className="absolute top-3 right-3 size-2 rounded-full bg-brand" aria-hidden />
            </button>
            <div
              className="flex size-12 items-center justify-center rounded-full bg-brand-dark font-bold text-white"
              aria-label="Profil administrateur"
              role="img"
            >
              HA
            </div>
          </div>
        </header>

        <nav
          aria-label="Navigation mobile"
          className="flex gap-2 overflow-x-auto border-b bg-card px-4 py-2 lg:hidden"
        >
          {NAV.map(({ href, label }) => (
            <Link
              key={href}
              href={href}
              aria-current={pathname === href ? 'page' : undefined}
              className={cn(
                'shrink-0 rounded-lg px-3 py-2 text-sm',
                pathname === href ? 'bg-mint font-semibold' : 'text-muted-foreground',
              )}
            >
              {label}
            </Link>
          ))}
        </nav>

        <main className="flex-1 px-4 py-10 sm:px-10 lg:py-14">
          <div className="mx-auto flex max-w-7xl flex-col gap-10">{children}</div>
        </main>
        <footer className="mx-auto flex w-full max-w-7xl items-center justify-between px-4 pb-8 text-sm text-muted-foreground sm:px-10">
          <span>Work Safety Administration</span>
          <span>Mis à jour à l&apos;instant</span>
        </footer>
      </div>
      <AddCompanyDialog />
    </div>
  )
}
