'use client'

import { Award, BookOpen, Building2, Users } from 'lucide-react'
import { COURSES } from '@/lib/admin-data'
import { useAdminStore } from './admin-store'
import { StatCard } from './primitives'

export function OverviewStats() {
  const { companies, participants, certificates } = useAdminStore()
  return (
    <div className="grid gap-6 sm:grid-cols-2 xl:grid-cols-4">
      <StatCard icon={Building2} value={companies.length} label="Sociétés clientes" hint="organisations suivies" />
      <StatCard icon={Users} value={participants.length} label="Participants" hint="comptes suivis" />
      <StatCard icon={Award} value={certificates.length} label="Certificats délivrés" hint="toutes formations" />
      <StatCard icon={BookOpen} value={COURSES.length} label="Cours disponibles" hint="HSE et Qualité" />
    </div>
  )
}
