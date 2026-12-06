'use client'

import { useState } from 'react'
import { ChevronDown } from 'lucide-react'
import { courseLabel } from '@/lib/admin-data'
import { useAdminStore } from './admin-store'
import { Card, CourseBadge, PageHeading } from './primitives'

export function ParticipantsView() {
  const { companies, participants } = useAdminStore()
  const [companyId, setCompanyId] = useState('all')
  const companyName = (id: string) => companies.find((c) => c.id === id)?.name ?? '—'

  const summaries = companies.map((c) => {
    const list = participants.filter((p) => p.companyId === c.id)
    const courses = [...new Set(list.map((p) => courseLabel(p.course)))].join(', ')
    return { ...c, count: list.length, courses }
  })
  const description = `${participants.length} inscrits : ${summaries
    .map((s) => `${s.count} en ${s.courses || '—'} chez ${s.name}`)
    .join(' et ')}.`

  const visible = companyId === 'all' ? participants : participants.filter((p) => p.companyId === companyId)

  return (
    <>
      <PageHeading title="Participants" description={description} />
      <Card className="grid gap-5 p-6 md:grid-cols-2">
        {summaries.map((s) => (
          <div key={s.id} className="rounded-2xl bg-secondary p-6">
            <p className="font-heading text-4xl font-bold">{s.count}</p>
            <p className="mt-2">
              {s.name} · {s.count} participants · {s.courses || '—'}
            </p>
          </div>
        ))}
      </Card>
      <Card className="flex flex-col gap-6 p-6">
        <div className="flex flex-wrap items-start justify-between gap-4">
          <div className="flex flex-col gap-1">
            <h2 className="font-sans text-xl font-bold">Participants</h2>
            <p className="text-sm text-muted-foreground">
              Liste des participants inscrits aux formations de sécurité.
            </p>
          </div>
          <div className="relative">
            <label htmlFor="company-filter" className="sr-only">
              Filtrer par société
            </label>
            <select
              id="company-filter"
              value={companyId}
              onChange={(e) => setCompanyId(e.target.value)}
              className="h-14 w-60 appearance-none rounded-xl border bg-card pr-10 pl-4 text-base outline-none focus-visible:ring-2 focus-visible:ring-ring/40"
            >
              <option value="all">Toutes les sociétés</option>
              {companies.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.name}
                </option>
              ))}
            </select>
            <ChevronDown
              className="pointer-events-none absolute top-1/2 right-4 size-4 -translate-y-1/2"
              aria-hidden
            />
          </div>
        </div>
        <div className="overflow-x-auto">
          <table className="w-full min-w-[640px] text-left">
            <thead className="bg-secondary text-sm font-bold text-muted-foreground uppercase">
              <tr>
                <th scope="col" className="px-6 py-6">Participant</th>
                <th scope="col" className="px-6 py-6">Société</th>
                <th scope="col" className="px-6 py-6">Formation</th>
              </tr>
            </thead>
            <tbody className="divide-y">
              {visible.map((p) => (
                <tr key={p.id} className="hover:bg-secondary/50">
                  <td className="px-6 py-7 font-bold">{p.name}</td>
                  <td className="px-6 py-7 text-muted-foreground">{companyName(p.companyId)}</td>
                  <td className="px-6 py-7">
                    <CourseBadge course={p.course} />
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </Card>
    </>
  )
}
