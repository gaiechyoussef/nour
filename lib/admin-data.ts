export type CourseId = 'HSE' | 'Qualite'

export type Course = {
  id: CourseId
  label: string
  description: string
  completion: number
  certificates: number
  tone: 'mint' | 'violet'
}

export type Company = {
  id: string
  name: string
  accounts: number
  capacity: number
  completion: number
  certificates: number
  courses: CourseId[]
  active: boolean
}

export type Participant = {
  id: string
  name: string
  companyId: string
  course: CourseId
}

export type Certificate = {
  id: string
  participantId: string
  issuedAt: string
  reference: string
}

export const COURSES: Course[] = [
  {
    id: 'HSE',
    label: 'HSE',
    description: 'Santé, sécurité au travail et maîtrise des risques environnementaux.',
    completion: 92,
    certificates: 4,
    tone: 'mint',
  },
  {
    id: 'Qualite',
    label: 'Qualité',
    description: 'Fondamentaux du management de la qualité et amélioration continue.',
    completion: 63,
    certificates: 2,
    tone: 'violet',
  },
]

export const courseLabel = (id: CourseId) => COURSES.find((c) => c.id === id)?.label ?? id

export const INITIAL_COMPANIES: Company[] = [
  {
    id: 'x',
    name: 'Société X',
    accounts: 8,
    capacity: 120,
    completion: 92,
    certificates: 8,
    courses: ['HSE', 'Qualite'],
    active: true,
  },
  {
    id: 'y',
    name: 'Société Y',
    accounts: 8,
    capacity: 80,
    completion: 84,
    certificates: 8,
    courses: ['HSE', 'Qualite'],
    active: true,
  },
]

const hse = [
  'Mounir',
  'Ahmed',
  'Nadia Ben Salem',
  'Karim Trabelsi',
  'Inès Gharbi',
  'Youssef Mansour',
  'Amel Jaziri',
  'Sami Khelifi',
]
const qualite = [
  'Salma',
  'Safe',
  'Rania Haddad',
  'Hichem Ben Amor',
  'Lamia Zribi',
  'Walid Chaabane',
  'Meriem Karray',
  'Omar Mejri',
]

export const INITIAL_PARTICIPANTS: Participant[] = [
  ...hse.map((name, i) => ({ id: `x-${i}`, name, companyId: 'x', course: 'HSE' as const })),
  ...qualite.map((name, i) => ({ id: `y-${i}`, name, companyId: 'y', course: 'Qualite' as const })),
]

export const INITIAL_CERTIFICATES: Certificate[] = [
  { id: 'c8', participantId: 'x-3', issuedAt: '2026-11-04', reference: 'TRABELSIKARIM-008' },
  { id: 'c7', participantId: 'x-4', issuedAt: '2026-11-02', reference: 'GHARBIINES-007' },
  { id: 'c6', participantId: 'x-5', issuedAt: '2026-10-30', reference: 'MANSOURYOUSSEF-006' },
  { id: 'c5', participantId: 'y-0', issuedAt: '2026-10-28', reference: 'SALMA-005' },
  { id: 'c4', participantId: 'y-1', issuedAt: '2026-10-25', reference: 'SAFE-004' },
  { id: 'c3', participantId: 'y-2', issuedAt: '2026-10-21', reference: 'HADDADRANIA-003' },
]

export function formatDate(iso: string) {
  return new Intl.DateTimeFormat('fr-FR', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
    timeZone: 'UTC',
  }).format(new Date(iso))
}
