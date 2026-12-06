'use client'

import Image from 'next/image'
import Link from 'next/link'
import { useRouter } from 'next/navigation'
import { useState } from 'react'
import { ArrowRight, Check, Eye, EyeOff, LockKeyhole, Mail } from 'lucide-react'

export default function LoginPage() {
  const router = useRouter()
  const [showPassword, setShowPassword] = useState(false)
  const [keepSignedIn, setKeepSignedIn] = useState(true)

  function handleSubmit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    router.push('/')
  }

  return (
    <main className="grid min-h-dvh bg-white min-[900px]:grid-cols-[1.04fr_0.96fr]">
      <section className="relative hidden min-h-dvh flex-col justify-between overflow-hidden bg-[#f1f8f5] p-12 xl:p-16 min-[900px]:flex">
        <div className="pointer-events-none absolute -top-40 -left-36 size-[32rem] rounded-full bg-[#d9f4e9] blur-3xl" aria-hidden />
        <div className="pointer-events-none absolute right-[-12rem] bottom-[-13rem] size-[32rem] rounded-full bg-[#dff5ee] blur-3xl" aria-hidden />

        <Link href="/" aria-label="NOUR, accueil" className="relative z-10 inline-flex w-fit rounded-xl bg-white/80 px-4 py-2">
          <Image src="/nour-logo.png" alt="NOUR" width={180} height={92} priority className="h-16 w-auto object-contain" />
        </Link>

        <div className="relative z-10 mx-auto flex w-full max-w-2xl flex-col items-center py-8">
          <Image
            src="/safety-training.png"
            alt="Une professionnelle en tenue de sécurité dans un espace de travail lumineux"
            width={1200}
            height={750}
            priority
            className="mb-8 w-full rounded-[2rem] object-cover mix-blend-multiply"
          />
          <div className="w-full max-w-xl">
            <p className="mb-4 text-sm font-bold tracking-[0.22em] text-[#168d76] uppercase">Work Safety Administration</p>
            <h1 className="font-heading text-4xl leading-[1.12] font-bold tracking-tight text-[#123f3a] xl:text-5xl">
              Stay safe.<br />Stay certified.
            </h1>
            <p className="mt-5 max-w-lg text-lg leading-8 text-[#66817b]">
              Learn the essentials of workplace safety and prove it with a certificate.
            </p>
            <ul className="mt-7 grid gap-3 text-sm font-semibold text-[#315d55] sm:grid-cols-2">
              {[
                'Interactive safety courses',
                'Timed quizzes with instant feedback',
                'Downloadable certificates',
                'Fire safety, PPE, ergonomics and more.',
              ].map((item) => (
                <li key={item} className="flex items-center gap-2.5">
                  <span className="flex size-6 shrink-0 items-center justify-center rounded-full bg-[#d8f2e9] text-[#078c76]">
                    <Check className="size-3.5" strokeWidth={3} aria-hidden />
                  </span>
                  {item}
                </li>
              ))}
            </ul>
          </div>
        </div>

        <p className="relative z-10 text-xs tracking-wide text-[#78918b]">© 2026 NOUR · Work Safety</p>
      </section>

      <section className="flex min-h-dvh items-center justify-center px-6 py-12 sm:px-10">
        <div className="w-full max-w-md">
          <Link href="/" aria-label="NOUR, accueil" className="mb-12 inline-flex rounded-xl bg-[#f2f8f5] px-3 py-2 min-[900px]:hidden">
            <Image src="/nour-logo.png" alt="NOUR" width={150} height={76} priority className="h-12 w-auto object-contain" />
          </Link>
          <div className="mb-9">
            <div className="mb-6 flex size-12 items-center justify-center rounded-2xl bg-[#e4f4ee] text-[#0f8c75]">
              <LockKeyhole className="size-5" aria-hidden />
            </div>
            <p className="mb-2 text-sm font-bold tracking-[0.2em] text-[#15977d] uppercase">NOUR · Work Safety</p>
            <h2 className="font-heading text-4xl font-bold tracking-tight text-[#123f3a]">Welcome back</h2>
            <p className="mt-3 text-base text-[#738983]">Sign in to continue your safety training.</p>
          </div>

          <form onSubmit={handleSubmit} className="flex flex-col gap-5">
            <div className="flex flex-col gap-2">
              <label htmlFor="work-email" className="text-sm font-bold text-[#244c45]">Work email</label>
              <div className="relative">
                <Mail className="pointer-events-none absolute top-1/2 left-4 size-5 -translate-y-1/2 text-[#8ca39d]" aria-hidden />
                <input
                  id="work-email"
                  name="email"
                  type="email"
                  autoComplete="username"
                  placeholder="you@company.com"
                  required
                  className="h-14 w-full rounded-xl border border-[#dfeae5] bg-white pr-4 pl-12 text-[#123f3a] outline-none transition focus:border-[#15977d] focus:ring-4 focus:ring-[#15977d]/10 placeholder:text-[#9aaea8]"
                />
              </div>
            </div>
            <div className="flex flex-col gap-2">
              <label htmlFor="work-password" className="text-sm font-bold text-[#244c45]">Password</label>
              <div className="relative">
                <LockKeyhole className="pointer-events-none absolute top-1/2 left-4 size-5 -translate-y-1/2 text-[#8ca39d]" aria-hidden />
                <input
                  id="work-password"
                  name="password"
                  type={showPassword ? 'text' : 'password'}
                  autoComplete="current-password"
                  placeholder="Enter your password"
                  required
                  className="h-14 w-full rounded-xl border border-[#dfeae5] bg-white pr-12 pl-12 text-[#123f3a] outline-none transition focus:border-[#15977d] focus:ring-4 focus:ring-[#15977d]/10 placeholder:text-[#9aaea8]"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((shown) => !shown)}
                  className="absolute top-1/2 right-3 flex size-9 -translate-y-1/2 items-center justify-center rounded-lg text-[#819791] hover:bg-[#f1f7f4] hover:text-[#123f3a]"
                  aria-label={showPassword ? 'Hide password' : 'Show password'}
                  aria-pressed={showPassword}
                >
                  {showPassword ? <EyeOff className="size-4" aria-hidden /> : <Eye className="size-4" aria-hidden />}
                </button>
              </div>
            </div>

            <div className="flex items-center justify-between gap-4 text-sm">
              <label className="flex cursor-pointer items-center gap-2.5 text-[#55726b]">
                <input
                  type="checkbox"
                  checked={keepSignedIn}
                  onChange={(event) => setKeepSignedIn(event.target.checked)}
                  className="size-4 rounded border-[#cbdad4] accent-[#0f8c75]"
                />
                Keep me signed in
              </label>
              <a href="mailto:admin@nour.example?subject=Password%20reset" className="font-bold text-[#0f8c75] hover:underline">
                Forgot password?
              </a>
            </div>

            <button
              type="submit"
              className="mt-2 flex h-14 items-center justify-center gap-2 rounded-xl bg-[#0f806d] px-5 font-bold text-white shadow-[0_8px_20px_rgba(15,128,109,0.16)] transition hover:bg-[#0c6f5e] focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0f806d]"
            >
              Sign in
              <ArrowRight className="size-4" aria-hidden />
            </button>
          </form>

          <p className="mt-8 text-center text-sm text-[#718780]">
            No account yet? <a href="mailto:admin@nour.example?subject=Training%20account" className="font-bold text-[#0f806d] hover:underline">Contact your administrator.</a>
          </p>
          <p className="mt-12 text-center text-xs text-[#9aada7]">Secure access to your training workspace</p>
        </div>
      </section>
    </main>
  )
}
