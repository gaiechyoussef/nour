'use client'

import { useState } from 'react'
import { useAdminStore } from './admin-store'
import { ArrowLink, Card, CourseBadge, Pill, ProgressBar, SearchInput, SectionHeading } from './primitives'

export function CompaniesCard({ showManageLink = false }: { showManageLink?: boolean }) {
  const { companies } = useAdminStore()
  const [query, setQuery] = useState('')
  const filtered = companies.filter((c) => c.name.toLowerCase().includes(query.trim().toLowerCase()))

  return (
    <Card className="overflow-hidden">
      <div className="flex flex-col gap-7 p-7">
        <SectionHeading
          title="Sociétés clientes"
          description="Progression consolidée des participants par société"
          action={showManageLink ? <ArrowLink href="/societes">Gérer les sociétés</ArrowLink> : undefined}
        />
        <SearchInput value={query} onChange={setQuery} placeholder="Rechercher une société" />
      </div>
      <div className="overflow-x-auto">
        <table className="w-full min-w-[900px] text-left">
          <thead className="bg-brand-dark text-sm font-bold text-white uppercase">
            <tr>
              <th scope="col" className="px-6 py-6">Société</th>
              <th scope="col" className="px-6 py-6">Comptes</th>
              <th scope="col" className="px-6 py-6">Complétion</th>
              <th scope="col" className="px-6 py-6">Certificats</th>
              <th scope="col" className="px-6 py-6">Cours</th>
              <th scope="col" className="px-6 py-6">Contrat</th>
            </tr>
          </thead>
          <tbody className="divide-y">
            {filtered.map((c) => (
              <tr key={c.id}>
                <td className="px-6 py-6">
                  <div className="flex items-center gap-4">
                    <span
                      className="flex size-11 items-center justify-center rounded-lg bg-mint font-bold text-primary"
                      aria-hidden
                    >
                      {c.name.replace(/^Société\s*/i, '').charAt(0).toUpperCase() || c.name.charAt(0)}
                    </span>
                    <div>
                      <p className="font-bold">{c.name}</p>
                      <p className="text-sm text-muted-foreground">société cliente</p>
                    </div>
                  </div>
                </td>
                <td className="px-6 py-6">
                  <span className="font-bold">{c.accounts}</span>
                  <span className="text-muted-foreground"> / {c.capacity}</span>
                </td>
                <td className="px-6 py-6">
                  <div className="flex items-center gap-4">
                    <div className="w-44">
                      <ProgressBar value={c.completion} label={`Complétion ${c.name}`} />
                    </div>
                    <span className="font-bold">{c.completion}%</span>
                  </div>
                </td>
                <td className="px-6 py-6">
                  <Pill>{c.certificates}</Pill>
                </td>
                <td className="px-6 py-6">
                  <div className="flex gap-1.5">
                    {c.courses.map((course) => (
                      <CourseBadge key={course} course={course} />
                    ))}
                  </div>
                </td>
                <td className="px-6 py-6">
                  <Pill>{c.active ? 'Actif' : 'Inactif'}</Pill>
                </td>
              </tr>
            ))}
            {filtered.length === 0 && (
              <tr>
                <td colSpan={6} className="px-6 py-10 text-center text-muted-foreground">
                  Aucune société ne correspond à votre recherche.
                </td>
              </tr>
            )}
          </tbody>
        </table>
      </div>
    </Card>
  )
}
