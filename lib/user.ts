import { api } from "@/lib/api";
import { forgetAll, keep, seen } from "@/lib/cache";
import type { Role } from "@/lib/qc";

export type StudentUser = {
  id: string;
  name: string;
  email?: string;
  phone?: string;
  /* "trial": a new account's free week (server/users.ts, startTrial). It opens what a paid plan opens and ends on
     planExpiresAt, but it is not a paid plan: nothing to renew. */
  plan: "free" | "trial" | "season" | "bundle" | "monthly";
  planExpiresAt?: string /* ISO */;
  /* A paid plan that has run out (plan is then "free"): which one, and when it ended. Buying again is a renewal. */
  endedPlan?: "season" | "monthly";
  planEndedAt?: string /* ISO */;
};

/* role is "student" for everyone except Markhor Prep staff (lib/qc.ts). */
/* area and exams: what the account is preparing for (lib/exams.ts). A new account starts on all of pre-medical.
   A copy kept by an older version of the site has neither field. */
export type AccountUser = StudentUser & { methods: ("email" | "phone" | "google" | "apple")[]; role: Role; area?: string | null; exams?: string[]; testing?: boolean };

/* testing: an admin trying the site as a student (the admin panel's "Test as a student"). The plan, area and exams
   above are then the test's, and the pages treat the account as a student. */

const KEY = "me";
/* The account as this browser last saw it, so pages can draw their frame before the server answers.
   Only for drawing: the server decides what the account may load. */
export const lastUser = () => seen<AccountUser>(KEY, true) ?? null;
export function rememberUser(u: AccountUser | null) {
  if (u && lastUser()?.id === u.id) keep(KEY, u, true);
  else { forgetAll(); if (u) keep(KEY, u, true); }
}

/* The signed-in student, or null when signed out (or when the API can't be reached).
   Accounts made with a phone number have no email. Every page asks, and moving between pages shouldn't mean asking
   the server again each time, so an answer is shared for half a minute. The server checks the session on every data
   request anyway; this only decides what the frame draws and whether to send a signed-out visitor to sign in. */
const SHARE_MS = 30_000;
let asking: Promise<AccountUser | null> | null = null;
let askedAt = 0;
export function getCurrentUser(): Promise<AccountUser | null> {
  if (asking && Date.now() - askedAt > SHARE_MS) asking = null;
  if (!asking) {
    askedAt = Date.now();
    const p: Promise<AccountUser | null> = api<{ user: AccountUser | null }>("/api/auth/me")
      .then(({ user }) => {
        rememberUser(user);
        // Only a signed-in answer is shared; signed out, the next page asks again (it may be just after signing in).
        if (!user && asking === p) asking = null;
        return user;
      }, () => {
        // A failed ask isn't shared: the next page asks again.
        if (asking === p) asking = null;
        return null;
      });
    asking = p;
  }
  return asking;
}

/* After the account itself changes here (a new name): the next ask gets this copy. */
export function knowUser(u: AccountUser) {
  rememberUser(u);
  asking = Promise.resolve(u);
  askedAt = Date.now();
  // The frame around the page (sidebar name, plan) shows the change at once, not after the next page.
  if (typeof window !== "undefined") window.dispatchEvent(new CustomEvent<AccountUser>(USER_EVENT, { detail: u }));
}
export const USER_EVENT = "me-changed";

/* On sign-out: the next ask goes to the server. */
export function forgetUser() {
  asking = null;
}
