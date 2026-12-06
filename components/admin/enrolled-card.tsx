'use client'

import Link from 'next/link'
import { ArrowRight, Users } from 'lucide-react'
import { useAdminStore } from './admin-store'
import { Card } from './primitives'

export function EnrolledCard() {
  const { participants } = useAdminStore()
  return (
    <Card className="flex items-center gap-5 p-6">
      <div className="flex size-12 shrink-0 items-center justify-center rounded-xl bg-mint text-primary">
        <Users className="size-5" aria-hidden />
      </div>
      <div className="flex-1">
        <p className="font-bold">{participants.length} participants inscrits</p>
        <p className="text-sm text-muted-foreground">Répartis sur les deux programmes de formation.</p>
      </div>
      <Link
        href="/participants"
        aria-label="Voir les participants"
        className="flex size-11 items-center justify-center rounded-xl border text-primary hover:bg-secondary"
      >
        <ArrowRight className="size-5" aria-hidden />
      </Link>
    </Card>
  )
}
