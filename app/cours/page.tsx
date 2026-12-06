import { CoursesSection } from '@/components/admin/courses-section'
import { EnrolledCard } from '@/components/admin/enrolled-card'
import { PageHeading } from '@/components/admin/primitives'

export const metadata = { title: 'Cours — NOUR' }

export default function CoursesPage() {
  return (
    <>
      <PageHeading title="Cours disponibles" description="Suivez la performance globale de chaque programme." />
      <CoursesSection />
      <EnrolledCard />
    </>
  )
}
