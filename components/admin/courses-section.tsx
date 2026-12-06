'use client'

import { Check, ShieldCheck } from 'lucide-react'
import { COURSES } from '@/lib/admin-data'
import { cn } from '@/lib/utils'
import { useAdminStore } from './admin-store'
import { ArrowLink, Card, ProgressBar, SectionHeading } from './primitives'

export function CoursesSection() {
  const { participants } = useAdminStore()

  return (
    <section className="flex flex-col gap-5" aria-label="Cours disponibles">
      <SectionHeading
        title="Cours disponibles"
        description="Performance globale par programme"
        action={<ArrowLink href="/cours">Gérer les cours</ArrowLink>}
      />
      <div className="grid gap-6 md:grid-cols-2">
        {COURSES.map((course) => {
          const Icon = course.tone === 'mint' ? ShieldCheck : Check
          const count = participants.filter((p) => p.course === course.id).length
          return (
            <Card key={course.id} className="flex flex-col gap-7 p-7">
              <div className="flex items-start justify-between gap-4">
                <div className="flex items-center gap-4">
                  <div
                    className={cn(
                      'flex size-12 items-center justify-center rounded-xl',
                      course.tone === 'mint' ? 'bg-mint text-primary' : 'bg-violet-soft text-violet',
                    )}
                  >
                    <Icon className="size-5" aria-hidden />
                  </div>
                  <div>
                    <p className="text-sm tracking-[0.15em] text-muted-foreground uppercase">Programme</p>
                    <h3 className="font-sans text-xl font-bold">{course.label}</h3>
                  </div>
                </div>
                <p className="font-heading text-4xl font-bold text-primary">{course.completion}%</p>
              </div>
              <p className="text-muted-foreground">{course.description}</p>
              <ProgressBar value={course.completion} label={`Complétion ${course.label}`} />
              <dl className="flex gap-12">
                <div className="flex flex-col gap-1">
                  <dt className="text-muted-foreground">Participants</dt>
                  <dd className="font-bold">{count}</dd>
                </div>
                <div className="flex flex-col gap-1">
                  <dt className="text-muted-foreground">Certificats</dt>
                  <dd className="font-bold">{course.certificates}</dd>
                </div>
              </dl>
            </Card>
          )
        })}
      </div>
    </section>
  )
}
