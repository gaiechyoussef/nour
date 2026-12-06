import { CompaniesCard } from '@/components/admin/companies-card'
import { PageHeading } from '@/components/admin/primitives'

export const metadata = { title: 'Sociétés — NOUR' }

export default function CompaniesPage() {
  return (
    <>
      <PageHeading
        title="Sociétés clientes"
        description="Consultez le nombre de participants et la progression des formations."
      />
      <CompaniesCard />
    </>
  )
}
