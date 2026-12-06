'use client'

import { useState } from 'react'
import { Award, Download, Users } from 'lucide-react'
import { courseLabel, formatDate } from '@/lib/admin-data'
import { useAdminStore } from './admin-store'
import { Card, CourseBadge, PageHeading, SearchInput, SectionHeading, StatCard } from './primitives'

export function CertificatesView() {
  const { certificates, participants, companies } = useAdminStore()
  const [query, setQuery] = useState('')

  const rows = certificates.flatMap((cert) => {
    const p = participants.find((x) => x.id === cert.participantId)
    if (!p) return []
    const company = companies.find((c) => c.id === p.companyId)?.name ?? '—'
    return [{ ...cert, participant: p.name, company, course: p.course }]
  })
  const q = query.trim().toLowerCase()
  const visible = rows.filter((r) =>
    [r.participant, r.company, r.reference, courseLabel(r.course)].some((v) => v.toLowerCase().includes(q)),
  )

  function exportCsv() {
    const escape = (v: string) => `"${v.replace(/"/g, '""')}"`
    const lines = [
      ['Participant', 'Société', 'Programme', 'Délivré le', 'Référence'].join(';'),
      ...visible.map((r) =>
        [r.participant, r.company, courseLabel(r.course), r.issuedAt, r.reference].map(escape).join(';'),
      ),
    ]
    const blob = new Blob(['\uFEFF' + lines.join('\n')], { type: 'text/csv;charset=utf-8' })
    const url = URL.createObjectURL(blob)
    const a = document.createElement('a')
    a.href = url
    a.download = 'certificats.csv'
    a.click()
    URL.revokeObjectURL(url)
  }

  return (
    <>
      <PageHeading title="Certificats" description="Retrouvez les attestations délivrées à vos participants." />
      <div className="grid gap-6 md:grid-cols-2">
        <StatCard icon={Award} value={certificates.length} label="Certificats délivrés" hint="sur les deux programmes" />
        <StatCard icon={Users} value={participants.length} label="Participants suivis" hint="toutes sociétés" />
      </div>
      <Card className="overflow-hidden">
        <div className="flex flex-col gap-7 p-7">
          <SectionHeading
            title="Derniers certificats"
            description="Attestations de formation récemment délivrées"
            action={
              <button
                type="button"
                onClick={exportCsv}
                className="flex h-12 items-center gap-2 rounded-xl border bg-card px-5 font-bold hover:bg-secondary"
              >
                <Download className="size-5" aria-hidden />
                Exporter
              </button>
            }
          />
          <SearchInput value={query} onChange={setQuery} placeholder="Rechercher un certificat" />
        </div>
        <div className="overflow-x-auto">
          <table className="w-full min-w-[900px] text-left">
            <thead className="bg-secondary text-sm font-bold text-muted-foreground uppercase">
              <tr>
                <th scope="col" className="px-6 py-6">Participant</th>
                <th scope="col" className="px-6 py-6">Société</th>
                <th scope="col" className="px-6 py-6">Programme</th>
                <th scope="col" className="px-6 py-6">Délivré le</th>
                <th scope="col" className="px-6 py-6">Référence</th>
                <th scope="col" className="px-6 py-6"><span className="sr-only">Statut</span></th>
              </tr>
            </thead>
            <tbody className="divide-y">
              {visible.map((r) => (
                <tr key={r.id}>
                  <td className="px-6 py-7 font-bold">{r.participant}</td>
                  <td className="px-6 py-7 text-muted-foreground">{r.company}</td>
                  <td className="px-6 py-7"><CourseBadge course={r.course} /></td>
                  <td className="px-6 py-7 text-muted-foreground">
                    <time dateTime={r.issuedAt}>{formatDate(r.issuedAt)}</time>
                  </td>
                  <td className="px-6 py-7 font-mono text-sm text-muted-foreground">{r.reference}</td>
                  <td className="px-6 py-7">
                    <span className="flex items-center gap-2 text-sm font-bold text-primary">
                      <Award className="size-4" aria-hidden />
                      Délivré
                    </span>
                  </td>
                </tr>
              ))}
              {visible.length === 0 && (
                <tr>
                  <td colSpan={6} className="px-6 py-10 text-center text-muted-foreground">
                    Aucun certificat trouvé.
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>
      </Card>
    </>
  )
}
