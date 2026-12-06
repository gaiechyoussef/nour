import Link from 'next/link'
import { ArrowRight, Search, type LucideIcon } from 'lucide-react'
import { courseLabel, type CourseId } from '@/lib/admin-data'
import { cn } from '@/lib/utils'

export function PageHeading({
  eyebrow,
  title,
  description,
}: {
  eyebrow?: string
  title: string
  description: string
}) {
  return (
    <div className="flex flex-col gap-3">
      {eyebrow && (
        <p className="text-sm font-bold tracking-[0.2em] text-primary uppercase">{eyebrow}</p>
      )}
      <h1 className="text-4xl font-bold tracking-tight text-balance sm:text-5xl">{title}</h1>
      <p className="text-lg text-muted-foreground">{description}</p>
    </div>
  )
}

export function Card({ className, ...props }: React.ComponentProps<'section'>) {
  return (
    <section
      className={cn('rounded-3xl border bg-card shadow-[0_2px_12px_rgba(15,59,54,0.04)]', className)}
      {...props}
    />
  )
}

export function SectionHeading({
  title,
  description,
  action,
  as: Tag = 'h2',
}: {
  title: string
  description: string
  action?: React.ReactNode
  as?: 'h2' | 'h3'
}) {
  return (
    <div className="flex flex-wrap items-end justify-between gap-4">
      <div className="flex flex-col gap-2">
        <Tag className="text-2xl font-bold tracking-tight sm:text-3xl">{title}</Tag>
        <p className="text-muted-foreground">{description}</p>
      </div>
      {action}
    </div>
  )
}

export function ArrowLink({ href, children }: { href: string; children: React.ReactNode }) {
  return (
    <Link href={href} className="flex items-center gap-2 font-bold text-primary hover:underline">
      {children}
      <ArrowRight className="size-4" aria-hidden />
    </Link>
  )
}

export function StatCard({
  icon: Icon,
  value,
  label,
  hint,
}: {
  icon: LucideIcon
  value: number
  label: string
  hint: string
}) {
  return (
    <Card className="flex flex-col gap-1 p-7">
      <div className="mb-5 flex size-12 items-center justify-center rounded-xl bg-mint text-primary">
        <Icon className="size-5" aria-hidden />
      </div>
      <p className="font-heading text-4xl font-bold">{value}</p>
      <p className="text-lg font-bold">{label}</p>
      <p className="text-muted-foreground">{hint}</p>
    </Card>
  )
}

export function CourseBadge({ course }: { course: CourseId }) {
  return (
    <span
      className={cn(
        'inline-flex items-center rounded-full px-4 py-1.5 text-sm font-bold',
        course === 'HSE' ? 'bg-mint text-primary' : 'bg-violet-soft text-violet',
      )}
    >
      {courseLabel(course)}
    </span>
  )
}

export function Pill({ children }: { children: React.ReactNode }) {
  return (
    <span className="inline-flex items-center rounded-full bg-mint px-4 py-1.5 text-sm font-bold text-primary">
      {children}
    </span>
  )
}

export function ProgressBar({ value, label }: { value: number; label: string }) {
  return (
    <div
      role="progressbar"
      aria-label={label}
      aria-valuenow={value}
      aria-valuemin={0}
      aria-valuemax={100}
      className="h-2.5 w-full overflow-hidden rounded-full bg-mint"
    >
      <div className="h-full rounded-full bg-brand" style={{ width: `${value}%` }} />
    </div>
  )
}

export function SearchInput({
  value,
  onChange,
  placeholder,
}: {
  value: string
  onChange: (v: string) => void
  placeholder: string
}) {
  return (
    <div className="relative w-full max-w-xs">
      <Search
        className="pointer-events-none absolute top-1/2 left-4 size-5 -translate-y-1/2 text-muted-foreground"
        aria-hidden
      />
      <input
        type="search"
        value={value}
        onChange={(e) => onChange(e.target.value)}
        placeholder={placeholder}
        aria-label={placeholder}
        className="h-14 w-full rounded-xl border bg-card pr-4 pl-12 outline-none placeholder:text-muted-foreground/80 focus-visible:ring-2 focus-visible:ring-ring/40"
      />
    </div>
  )
}
