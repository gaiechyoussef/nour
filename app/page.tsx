import { CompaniesCard } from '@/components/admin/companies-card'
import { CoursesSection } from '@/components/admin/courses-section'
import { OverviewStats } from '@/components/admin/overview-stats'
import { PageHeading } from '@/components/admin/primitives'

export default function OverviewPage() {
  return (
    <>
      <div className="flex flex-col gap-4">
        <PageHeading
          eyebrow="Dashboard administrateur principal"
          title="Vue d’ensemble de la plateforme"
          description="Suivez les sociétés clientes, les participants et la performance des formations."
        />
        <p className="flex items-center gap-2 self-end text-sm text-muted-foreground">
          <span className="size-2 rounded-full bg-brand" aria-hidden />
          Dernière synchronisation <strong className="text-foreground">maintenant</strong>
        </p>
      </div>
      <OverviewStats />
      <CompaniesCard showManageLink />
      <CoursesSection />
    </>
  )
}
