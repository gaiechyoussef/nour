'use client'

import { useState } from 'react'
import { Building2, Plus } from 'lucide-react'
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogTitle,
} from '@/components/ui/dialog'
import { COURSES, type CourseId } from '@/lib/admin-data'
import { cn } from '@/lib/utils'
import { useAdminStore } from './admin-store'

const MAX_PARTICIPANTS = 50

export function AddCompanyDialog() {
  const { dialogOpen, setDialogOpen, addCompany } = useAdminStore()
  const [name, setName] = useState('')
  const [count, setCount] = useState('0')
  const [courses, setCourses] = useState<CourseId[]>(['HSE'])
  const [error, setError] = useState<string | null>(null)

  function reset() {
    setName('')
    setCount('0')
    setCourses(['HSE'])
    setError(null)
  }

  function onOpenChange(open: boolean) {
    setDialogOpen(open)
    if (!open) reset()
  }

  function toggle(id: CourseId) {
    setCourses((prev) => (prev.includes(id) ? prev.filter((c) => c !== id) : [...prev, id]))
  }

  function onSubmit(e: React.FormEvent) {
    e.preventDefault()
    const trimmed = name.trim()
    const n = Number(count)
    if (!trimmed) return setError('Veuillez saisir le nom de la société.')
    if (!Number.isInteger(n) || n < 0 || n > MAX_PARTICIPANTS)
      return setError(`Le nombre de participants doit être entre 0 et ${MAX_PARTICIPANTS}.`)
    if (courses.length === 0) return setError('Choisissez au moins un cours.')
    addCompany({ name: trimmed.slice(0, 80), participants: n, courses })
    onOpenChange(false)
  }

  return (
    <Dialog open={dialogOpen} onOpenChange={onOpenChange}>
      <DialogContent className="gap-0 rounded-3xl p-8 sm:max-w-lg">
        <div className="flex size-14 items-center justify-center rounded-2xl bg-mint text-primary">
          <Building2 className="size-6" aria-hidden />
        </div>
        <p className="mt-6 text-sm font-bold tracking-[0.15em] text-primary uppercase">
          Nouvelle organisation
        </p>
        <DialogTitle className="mt-3 font-sans text-2xl font-normal">Ajouter une société</DialogTitle>
        <DialogDescription className="mt-3 text-base leading-relaxed text-muted-foreground">
          Renseignez les participants et choisissez les formations de cette société.
        </DialogDescription>

        <form onSubmit={onSubmit} className="mt-6 flex flex-col gap-5" noValidate>
          <div className="flex flex-col gap-2">
            <label htmlFor="company-name" className="font-bold">
              Nom de la société
            </label>
            <input
              id="company-name"
              value={name}
              onChange={(e) => setName(e.target.value)}
              placeholder="Ex. Société Z"
              maxLength={80}
              className="h-14 rounded-xl border bg-card px-4 text-base outline-none placeholder:text-muted-foreground/70 focus-visible:ring-2 focus-visible:ring-ring/40"
            />
          </div>
          <div className="flex flex-col gap-2">
            <label htmlFor="company-count" className="font-bold">
              Nombre de participants
            </label>
            <input
              id="company-count"
              type="number"
              inputMode="numeric"
              min={0}
              max={MAX_PARTICIPANTS}
              value={count}
              onChange={(e) => setCount(e.target.value)}
              aria-describedby="company-count-hint"
              className="h-14 rounded-xl border bg-card px-4 text-base outline-none focus-visible:ring-2 focus-visible:ring-ring/40"
            />
            <p id="company-count-hint" className="text-sm text-muted-foreground">
              {`Jusqu'à ${MAX_PARTICIPANTS} participants.`}
            </p>
          </div>
          <fieldset className="flex flex-col gap-2">
            <legend className="mb-2 font-bold">Choisir les cours</legend>
            <div className="grid grid-cols-2 gap-3">
              {COURSES.map((c) => {
                const checked = courses.includes(c.id)
                return (
                  <label
                    key={c.id}
                    className={cn(
                      'flex h-14 cursor-pointer items-center gap-3 rounded-xl border px-4 font-bold transition-colors',
                      checked ? 'border-brand/40 bg-mint/60' : 'bg-card hover:bg-secondary',
                    )}
                  >
                    <input
                      type="checkbox"
                      checked={checked}
                      onChange={() => toggle(c.id)}
                      className="size-5 accent-primary"
                    />
                    {c.label}
                  </label>
                )
              })}
            </div>
          </fieldset>

          {error && (
            <p role="alert" className="text-sm font-semibold text-destructive">
              {error}
            </p>
          )}

          <div className="mt-2 flex items-center justify-end gap-4">
            <button
              type="button"
              onClick={() => onOpenChange(false)}
              className="rounded-xl px-5 py-3 font-bold text-muted-foreground hover:text-foreground"
            >
              Annuler
            </button>
            <button
              type="submit"
              className="flex items-center gap-2 rounded-xl bg-primary px-6 py-4 font-bold text-primary-foreground transition-opacity hover:opacity-90"
            >
              <Plus className="size-5" aria-hidden />
              Créer la société
            </button>
          </div>
        </form>
      </DialogContent>
    </Dialog>
  )
}
