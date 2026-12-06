'use client'

import { createContext, useCallback, useContext, useMemo, useState } from 'react'
import {
  INITIAL_CERTIFICATES,
  INITIAL_COMPANIES,
  INITIAL_PARTICIPANTS,
  type Certificate,
  type Company,
  type CourseId,
  type Participant,
} from '@/lib/admin-data'

type NewCompany = { name: string; participants: number; courses: CourseId[] }

type AdminStore = {
  companies: Company[]
  participants: Participant[]
  certificates: Certificate[]
  addCompany: (input: NewCompany) => void
  dialogOpen: boolean
  setDialogOpen: (open: boolean) => void
}

const AdminStoreContext = createContext<AdminStore | null>(null)

export function AdminStoreProvider({ children }: { children: React.ReactNode }) {
  const [companies, setCompanies] = useState(INITIAL_COMPANIES)
  const [participants, setParticipants] = useState(INITIAL_PARTICIPANTS)
  const [certificates] = useState(INITIAL_CERTIFICATES)
  const [dialogOpen, setDialogOpen] = useState(false)

  const addCompany = useCallback(({ name, participants: count, courses }: NewCompany) => {
    const id = crypto.randomUUID()
    setCompanies((prev) => [
      ...prev,
      {
        id,
        name,
        accounts: count,
        capacity: count,
        completion: 0,
        certificates: 0,
        courses,
        active: true,
      },
    ])
    setParticipants((prev) => [
      ...prev,
      ...Array.from({ length: count }, (_, i) => ({
        id: `${id}-${i}`,
        name: `Participant ${i + 1}`,
        companyId: id,
        course: courses[i % courses.length],
      })),
    ])
  }, [])

  const value = useMemo(
    () => ({ companies, participants, certificates, addCompany, dialogOpen, setDialogOpen }),
    [companies, participants, certificates, addCompany, dialogOpen],
  )

  return <AdminStoreContext.Provider value={value}>{children}</AdminStoreContext.Provider>
}

export function useAdminStore() {
  const ctx = useContext(AdminStoreContext)
  if (!ctx) throw new Error('useAdminStore must be used within AdminStoreProvider')
  return ctx
}
