"use client";

import { ask } from "@/components/admin/Ask";
import { useCallback, useEffect, useState } from "react";
import { PageHead } from "@/components/app/AppShell";
import Empty from "@/components/app/Empty";
import { friendlyError } from "@/lib/auth";
import { type AdminUser, type UserDetail, actionNames, noteNames, createAccount, getUser, lastUsers, listUsers, resetDevices, setPlan, setRole, signOutUser } from "@/lib/admin";
import { day, dayYear, fullDay, planNames } from "@/lib/format";

const methodNames: Record<string, string> = { email: "Email", phone: "Phone", google: "Google", apple: "Apple" };
import { formatPhone } from "@/lib/phone";
import { type Role, roleNames, roles } from "@/lib/qc";
import type { AccountUser } from "@/lib/user";

const filters = [
  { id: "", label: "Everyone" },
  { id: "paid", label: "Paid" },
  { id: "free", label: "Free" },
  { id: "staff", label: "Staff" },
];

const planActive = (u: AdminUser) => u.plan !== "free" && (!u.planExpiresAt || Date.parse(u.planExpiresAt) > Date.now());
const isoDay = (d: Date) => d.toISOString().slice(0, 10);

/* /admin/users — find an account, give it a plan by hand, change its role, or clear its devices. Admins only. */
export default function Users({ user: me }: { user: AccountUser }) {
  const [q, setQ] = useState("");
  // The overview's "Accounts to look at" links here with ?q=.
  useEffect(() => { const asked = new URLSearchParams(window.location.search).get("q"); if (asked) setQ(asked); }, []);
  const [filter, setFilter] = useState("");
  const [users, setUsers] = useState<AdminUser[] | null>(() => lastUsers()?.users ?? null);
  const [more, setMore] = useState(() => lastUsers()?.hasMore ?? false);
  const [loadingMore, setLoadingMore] = useState(false);
  const [err, setErr] = useState("");
  const [sel, setSel] = useState<string | null>(null);
  const [toast, setToast] = useState("");
  const [meOwner, setMeOwner] = useState(() => lastUsers()?.meOwner ?? false);

  const load = useCallback(() => listUsers(q, filter).then((r) => { setUsers(r.users); setMore(r.hasMore); setMeOwner(r.meOwner); }, (e) => setErr(friendlyError(e))), [q, filter]);
  const loadMore = async () => {
    if (!users) return;
    setLoadingMore(true);
    try {
      const r = await listUsers(q, filter, users.length);
      // An account that signed up in between can shift the pages, so skip any we already have.
      setUsers((have) => [...(have ?? []), ...r.users.filter((u) => !(have ?? []).some((x) => x.id === u.id))]);
      setMore(r.hasMore);
    } catch (e) { setErr(friendlyError(e)); }
    setLoadingMore(false);
  };
  useEffect(() => { const t = setTimeout(load, q ? 250 : 0); return () => clearTimeout(t); }, [load, q]);
  useEffect(() => {
    const p = new URLSearchParams(window.location.search);
    if (p.get("id")) setSel(p.get("id"));
    if (p.get("q")) setQ(p.get("q")!);
  }, []);
  // The open account is kept in the address, so a reload comes back to it.
  useEffect(() => {
    const url = new URL(window.location.href);
    if (sel && sel !== "new") url.searchParams.set("id", sel); else url.searchParams.delete("id");
    if (url.href !== window.location.href) window.history.replaceState(window.history.state, "", url.pathname + url.search);
  }, [sel]);
  useEffect(() => { if (toast) { const t = setTimeout(() => setToast(""), toast.includes("password is") ? 30000 : 3000); return () => clearTimeout(t); } }, [toast]);

  return (
    <div className="dgrid">
      <PageHead title="Users and plans" sub="Find an account to change its plan or role, or clear its devices.">
        <a className="dpill light small" href="/api/admin/users/export" download>Download CSV</a>
        <button type="button" className="dpill dark small" onClick={() => setSel("new")}>Add account</button>
      </PageHead>
      <div className="q-head">
        <nav className="stage-tabs" aria-label="Filter">
          {filters.map((f) => <button key={f.id} type="button" className="stab" aria-pressed={filter === f.id} onClick={() => setFilter(f.id)}>{f.label}</button>)}
        </nav>
        <input type="search" className="user-search" placeholder="Search name, email, phone or account ID" value={q} onChange={(e) => setQ(e.target.value)} aria-label="Search accounts" />
      </div>
      {err && <p className="note-bad">{err}</p>}

      <div className={`users-cols${sel ? " open" : ""}`}>
        <section className="dcard panel users-list">
          {users === null ? <div className="sk" style={{ height: 240 }} />
            : users.length === 0 ? <Empty title="No accounts found" text={q ? "Try another search." : "Accounts appear here as students sign up."} />
            : (
              <div className="table-scroll"><table className="utable">
                <thead><tr><th>Account</th><th>Plan</th><th>Role</th><th className="hide-sm">Devices</th><th className="hide-sm">Joined</th></tr></thead>
                <tbody>
                  {users.map((u) => (
                    <tr key={u.id} aria-selected={u.id === sel} onClick={() => setSel(u.id)}>
                      <td>
                        <button type="button" className="link-row" onClick={() => setSel(u.id)}>
                          <b>{u.name || "No name"}{u.id === me.id ? " (you)" : ""}</b>
                          <span className="muted small">{u.email ?? (u.phone ? formatPhone(u.phone) : "")}</span>
                        </button>
                      </td>
                      <td>{planActive(u) ? <span className="badge good">{planNames[u.plan]}</span> : u.role !== "student" ? <span className="muted">Staff</span> : <span className="muted">Free</span>}</td>
                      <td>{u.owner ? <span className="badge">Owner</span> : u.role === "student" ? <span className="muted">Student</span> : <span className="badge">{roleNames[u.role]}</span>}</td>
                      <td className="hide-sm">{u.devices}/2</td>
                      <td className="hide-sm muted">{dayYear(u.createdAt)}</td>
                    </tr>
                  ))}
                </tbody>
              </table></div>
            )}
          {users && more && <div><button type="button" className="dpill light small" disabled={loadingMore} onClick={loadMore}>{loadingMore ? "Loading…" : "Show more accounts"}</button></div>}
        </section>

        {sel === "new" && <AddAccount meOwner={meOwner} onClose={() => setSel(null)} onCreated={(u, pw) => { navigator.clipboard?.writeText(pw).catch(() => {}); setToast(`Account created for ${u.name}. Their password is ${pw} (copied). Send it to them yourself.`); setSel(u.id); load(); }} />}
        {sel && sel !== "new" && <Detail key={sel} id={sel} me={me} onClose={() => setSel(null)} onChanged={(m) => { setToast(m); load(); }} />}
      </div>
      {toast && <div className="toast" role="status">{toast}</div>}
    </div>
  );
}

/* How long each plan runs when it is opened by hand: 1 month 30 days, 3 months 90, full access a year. */
const planDays = (p: AdminUser["plan"]) => (p === "monthly" ? 30 : p === "season" ? 90 : 365);
/* A new end date for a plan chosen by hand: from today, or from the end of the same plan still running. */
const endFrom = (u: AdminUser, p: AdminUser["plan"]) => {
  const running = planActive(u) && u.plan === p && u.planExpiresAt ? new Date(u.planExpiresAt).getTime() : 0;
  return isoDay(new Date(Math.max(Date.now(), running || 0) + (running ? 0 : planDays(p) * 864e5)));
};

function Detail({ id, me, onClose, onChanged }: { id: string; me: AccountUser; onClose: () => void; onChanged: (message: string) => void }) {
  const [d, setD] = useState<UserDetail | null>(null);
  const [err, setErr] = useState("");
  const [busy, setBusy] = useState(false);
  const [role, setR] = useState<Role>("student");
  const [plan, setP] = useState<AdminUser["plan"]>("free");
  const [until, setUntil] = useState("");

  const load = useCallback(() => getUser(id).then((x) => {
    setD(x);
    setR(x.user.role);
    setP(planActive(x.user) ? x.user.plan : "free");
    setUntil(x.user.planExpiresAt ? isoDay(new Date(x.user.planExpiresAt)) : isoDay(new Date(Date.now() + planDays(planActive(x.user) ? x.user.plan : "season") * 864e5)));
  }, (e) => setErr(friendlyError(e))), [id]);
  useEffect(() => { load(); }, [load]);

  const act = async (fn: () => Promise<unknown>, message: string, sure?: string) => {
    if (sure && !(await ask(sure))) return;
    setBusy(true); setErr("");
    try { await fn(); await load(); onChanged(message); } catch (e) { setErr(friendlyError(e)); } finally { setBusy(false); }
  };

  if (!d) return <aside className="dcard panel udetail">{err ? <p className="note-bad">{err}</p> : <div className="sk" style={{ height: 300 }} />}</aside>;
  const u = d.user;
  const self = u.id === me.id;
  // Nobody but the owner can change the owner's account (the server checks this too).
  const locked = u.owner && !self;
  const planChanged = plan !== (planActive(u) ? u.plan : "free") || (plan !== "free" && until !== (u.planExpiresAt ? isoDay(new Date(u.planExpiresAt)) : ""));

  return (
    <aside className="dcard panel udetail" aria-label={`Account ${u.name}`}>
      <div className="panel-h">
        <h2>{u.name || "No name"}{u.owner && <> <span className="badge">Owner</span></>}</h2>
        <button type="button" className="link" onClick={onClose}>Close</button>
      </div>
      <dl className="sum">
        {u.email && <div><dt>Email</dt><dd>{u.email}{!u.emailVerified && <span className="muted"> (not confirmed)</span>}</dd></div>}
        {u.phone && <div><dt>Phone</dt><dd>{formatPhone(u.phone)}</dd></div>}
        <div><dt>Signs in with</dt><dd>{[...new Set([u.email && "email", u.phone && "phone", ...d.methods].filter(Boolean) as string[])].map((m) => methodNames[m] ?? m).join(", ") || "–"}</dd></div>
        <div><dt>Joined</dt><dd>{fullDay(u.createdAt)}</dd></div>
        <div><dt>Last seen</dt><dd>{u.lastSeen ? fullDay(u.lastSeen) : "–"}</dd></div>
        <div><dt>Account ID</dt><dd><code className="small">{u.id}</code></dd></div>
      </dl>
      {d.study && (
        <dl className="kpis three">
          <div><dt>Answered</dt><dd>{d.study.answered.toLocaleString("en-GB")}</dd></div>
          <div><dt>Right</dt><dd>{d.study.answered ? `${Math.round((d.study.correct / d.study.answered) * 100)}%` : "–"}</dd></div>
          <div><dt>Tests</dt><dd>{d.study.tests}</dd></div>
        </dl>
      )}
      {d.study && <p className="muted small">{d.study.lastAnswer ? `Last answered a question on ${fullDay(d.study.lastAnswer)}.` : "Has not answered a question yet."}</p>}
      {err && <p className="note-bad" role="alert">{err}</p>}
      {locked && <p className="note-warn">This is the owner&apos;s account. Only the owner can change it.</p>}

      {!locked && <>
      <div className="usec">
        <h3 className="panel-title">Plan</h3>
        <p className="muted small">{planActive(u) ? `${planNames[u.plan]}${u.planExpiresAt ? ` until ${fullDay(u.planExpiresAt)}` : ""}.` : "Free plan."} Use this for refunds, gifts and support cases. Bank transfers are approved under Payments.</p>
        <div className="form-grid">
          <label className="fld">
            <span>Plan</span>
            <select value={plan} onChange={(e) => { const p = e.target.value as AdminUser["plan"]; setP(p); if (p !== "free") setUntil(endFrom(u, p)); }} disabled={busy}>
              {(Object.keys(planNames).filter((p) => p !== "trial") as AdminUser["plan"][]).map((p) => <option key={p} value={p}>{planNames[p]}</option>)}
            </select>
          </label>
          {plan !== "free" && <label className="fld"><span>Ends on</span><input type="date" value={until} min={isoDay(new Date())} onChange={(e) => setUntil(e.target.value)} disabled={busy} /></label>}
        </div>
        {plan !== "free" && <p className="muted small">Ends on {fullDay(`${until}T12:00:00+05:00`)}, {Math.max(0, Math.round((new Date(`${until}T23:59:59+05:00`).getTime() - Date.now()) / 864e5))} days from today.</p>}
        <div className="role-row">
          <button type="button" className="dpill dark small" disabled={busy || !planChanged}
            onClick={() => act(() => setPlan(u.id, plan, plan === "free" ? null : `${until}T23:59:59+05:00`), "Plan updated.",
              plan === "free" ? `End ${u.name || "this account"}'s plan now? They go back to the free plan.` : `Give ${u.name || "this account"} the ${planNames[plan].toLowerCase()} until ${fullDay(`${until}T12:00:00+05:00`)}?`)}>Save plan</button>
          {planActive(u) && u.plan !== "bundle" && <>
            <button type="button" className="dpill light small" disabled={busy} onClick={() => { const d = isoDay(new Date(Math.max(Date.now(), u.planExpiresAt ? new Date(u.planExpiresAt).getTime() : 0) + 30 * 864e5)); act(() => setPlan(u.id, u.plan, `${d}T23:59:59+05:00`), "30 days added.", `Add 30 days? The plan will end on ${fullDay(`${d}T12:00:00+05:00`)}.`); }}>Add 30 days</button>
            <button type="button" className="dpill light small" disabled={busy} onClick={() => { const d = isoDay(new Date(Math.max(Date.now(), u.planExpiresAt ? new Date(u.planExpiresAt).getTime() : 0) + 90 * 864e5)); act(() => setPlan(u.id, u.plan, `${d}T23:59:59+05:00`), "90 days added.", `Add 90 days? The plan will end on ${fullDay(`${d}T12:00:00+05:00`)}.`); }}>Add 90 days</button>
          </>}
        </div>
      </div>

      <div className="usec">
        <h3 className="panel-title">Role</h3>
        <p className="muted small">Writers add questions. Reviewers also blind-solve and check them. Admins can do everything here.</p>
        <div className="role-row">
          <select value={role} onChange={(e) => setR(e.target.value as Role)} disabled={busy || self} aria-label="Role">
            {roles.map((r) => <option key={r} value={r}>{roleNames[r]}</option>)}
          </select>
          <button type="button" className="dpill dark small" disabled={busy || role === u.role} onClick={() => act(() => setRole(u.id, role), `${u.name || "Account"} is now ${roleNames[role].toLowerCase()}.`, role === "admin" ? `Make ${u.name || "this account"} an admin? Admins can change plans, roles and every question.` : undefined)}>Save role</button>
        </div>
        {self && <p className="muted small">{u.owner ? "You're the owner: you always have admin access, and only you can add or remove admins." : "You can't change your own role."}</p>}
      </div>

      <div className="usec">
        <div className="panel-h"><h3 className="panel-title">Devices</h3><span className="muted small">{d.takeoversToday} takeover{d.takeoversToday === 1 ? "" : "s"} today</span></div>
        {d.devices.length ? (
          <ul className="devs">
            {d.devices.map((x) => <li key={x.id}><b>{x.label}</b>{x.active && <span className="badge good">Active</span>}<span className="muted small">added {day(new Date(x.created_at).toISOString())}, last used {day(new Date(x.last_seen_at).toISOString())}</span></li>)}
          </ul>
        ) : <p className="muted small">No devices registered.</p>}
        {d.takeoversToday >= 6 && <p className="note-warn">6 takeovers today, the daily limit: this account may be shared.</p>}
        <p className="muted small">{d.questionsToday} new question{d.questionsToday === 1 ? "" : "s"} given in the last 24 hours (limit 500).</p>
        {d.notes.length > 0 && (
          <ul className="devs">
            {d.notes.map((n, i) => <li key={i}><b>{noteNames[n.kind] ?? n.kind}</b><span className="muted small">{n.detail ? `${n.detail} · ` : ""}{day(new Date(n.created_at).toISOString())}</span></li>)}
          </ul>
        )}
        <div className="role-row">
          <button type="button" className="dpill light small" disabled={busy || !d.devices.length} onClick={() => act(() => resetDevices(u.id), "Devices cleared.", `Clear both device slots for ${u.name || "this account"} and sign it out everywhere? It doesn't count as one of their 30-day swaps.`)}>Reset devices</button>
          {!self && <button type="button" className="dpill light small" disabled={busy} onClick={() => act(() => signOutUser(u.id), "Signed out everywhere.", "Sign this account out on every device?")}>Sign out everywhere</button>}
        </div>
      </div>
      </>}

      {d.log.length > 0 && (
        <div className="usec">
          <h3 className="panel-title">Admin history</h3>
          <ul className="activity">
            {d.log.map((l, i) => <li key={i}><span><b>{l.actor ?? "Someone"}</b> · {actionNames[l.action] ?? l.action}{l.detail && <span className="muted"> · {l.detail}</span>}</span><span className="muted small">{day(new Date(l.created_at).toISOString())}</span></li>)}
          </ul>
        </div>
      )}
    </aside>
  );
}

/* A random starting password: 12 letters and digits, without look-alikes such as 0/O and 1/l. */
function makePassword() {
  const chars = "abcdefghjkmnpqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789";
  const bytes = crypto.getRandomValues(new Uint8Array(12));
  return Array.from(bytes, (b) => chars[b % chars.length]).join("");
}

/* Make an account by hand. It can sign in straight away with the email and password set here. */
function AddAccount({ meOwner, onClose, onCreated }: { meOwner: boolean; onClose: () => void; onCreated: (u: AdminUser, password: string) => void }) {
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState(makePassword);
  const [role, setR] = useState<Role>("student");
  const [busy, setBusy] = useState(false);
  const [err, setErr] = useState("");

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (role === "admin" && !(await ask(`Make ${name || "this account"} an admin? Admins can change plans, roles and every question.`, "Make admin"))) return;
    setBusy(true); setErr("");
    try { onCreated((await createAccount({ name, email, password, role })).user, password); } catch (x) { setErr(friendlyError(x)); setBusy(false); }
  };

  return (
    <aside className="dcard panel udetail" aria-label="Add account">
      <div className="panel-h">
        <h2>Add account</h2>
        <button type="button" className="link" onClick={onClose}>Close</button>
      </div>
      <p className="muted small">The account works straight away, with no confirmation email. Send the person their password yourself, and they can change it later from Forgot password.</p>
      <form className="usec" onSubmit={submit}>
        <label className="fld"><span>Name</span><input value={name} onChange={(e) => setName(e.target.value)} required minLength={2} maxLength={80} autoComplete="off" disabled={busy} /></label>
        <label className="fld"><span>Email</span><input type="email" value={email} onChange={(e) => setEmail(e.target.value)} required maxLength={254} autoComplete="off" disabled={busy} /></label>
        <label className="fld">
          <span>Password</span>
          <div className="role-row">
            <input value={password} onChange={(e) => setPassword(e.target.value)} required minLength={8} maxLength={200} autoComplete="new-password" spellCheck={false} disabled={busy} style={{ flex: 1, minWidth: 0 }} />
            <button type="button" className="dpill light small" disabled={busy} onClick={() => setPassword(makePassword())}>New one</button>
          </div>
        </label>
        <label className="fld">
          <span>Role</span>
          <select value={role} onChange={(e) => setR(e.target.value as Role)} disabled={busy}>
            {roles.filter((r) => r !== "admin" || meOwner).map((r) => <option key={r} value={r}>{roleNames[r]}</option>)}
          </select>
        </label>
        {!meOwner && <p className="muted small">Only the owner can add an admin.</p>}
        {err && <p className="note-bad" role="alert">{err}</p>}
        <div><button type="submit" className="dpill dark small" disabled={busy}>{busy ? "Adding…" : "Add account"}</button></div>
      </form>
    </aside>
  );
}
