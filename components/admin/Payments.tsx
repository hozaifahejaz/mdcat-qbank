"use client";

import { useCallback, useEffect, useState } from "react";
import { PageHead } from "@/components/app/AppShell";
import Empty from "@/components/app/Empty";
import { type Transfer, decideTransfer, getTransferProof, getTransfers, undoTransfer } from "@/lib/admin";
import { friendlyError } from "@/lib/auth";
import { money, paidWith, plans } from "@/lib/billing";
import { day, fullDay } from "@/lib/format";

type Tab = "pending" | "approved" | "rejected";
const tabs: { id: Tab; label: string }[] = [{ id: "pending", label: "To check" }, { id: "approved", label: "Approved" }, { id: "rejected", label: "Not accepted" }];

/* /admin/payments — money students sent to the bank account. Each one shows who sent what for which plan, with the
   screenshot they uploaded. Approving opens (or extends) that plan; turning one down needs a reason the student sees. */
export default function Payments() {
  const [tab, setTab] = useState<Tab>("pending");
  const [rows, setRows] = useState<Transfer[] | null>(null);
  const [counts, setCounts] = useState<Record<string, number>>({});
  const [err, setErr] = useState("");
  const load = useCallback((t: Tab) => {
    setRows(null);
    getTransfers(t).then((r) => { setRows(r.transfers); setCounts(r.counts); }, (e) => setErr(friendlyError(e)));
  }, []);
  useEffect(() => { load(tab); }, [tab, load]);

  return (
    <div className="dgrid">
      <PageHead title="Payments" sub="Bank transfers waiting for you. Check the screenshot against your bank account, then approve." />
      <div className="chips" role="group" aria-label="Show">
        {tabs.map((t) => <button key={t.id} type="button" className="chip" aria-pressed={tab === t.id} onClick={() => setTab(t.id)}>{t.label} <span className="muted">{counts[t.id] ?? 0}</span></button>)}
      </div>
      {err && <p className="note-bad" role="alert">{err}</p>}
      {!rows ? <div className="sk" style={{ height: 220 }} /> : !rows.length ? (
        <section className="dcard panel"><Empty title={tab === "pending" ? "Nothing to check" : "Nothing here yet"} text={tab === "pending" ? "When a student uploads a payment screenshot, it shows up here." : "Payments you have decided are kept here."} /></section>
      ) : (
        <section className="dcard panel xfers">
          {rows.map((t) => <Row key={t.id} t={t} onDone={() => load(tab)} />)}
        </section>
      )}
    </div>
  );
}

function Row({ t, onDone }: { t: Transfer; onDone: () => void }) {
  const [proof, setProof] = useState("");
  const [busy, setBusy] = useState("");
  const [err, setErr] = useState("");
  const [no, setNo] = useState(false);
  const [sure, setSure] = useState(false);
  const [note, setNote] = useState("");

  const show = () => { setBusy("proof"); getTransferProof(t.id).then((p) => { setProof(p); setBusy(""); }, (e) => { setErr(friendlyError(e)); setBusy(""); }); };
  const decide = (approve: boolean) => {
    setBusy(approve ? "yes" : "no");
    setErr("");
    decideTransfer(t.id, approve, note).then(onDone, (e) => { setErr(friendlyError(e)); setBusy(""); });
  };
  const running = t.user_plan !== "free" && t.plan_expires_at && t.plan_expires_at > Date.now();

  return (
    <article className="xfer">
      <div className="xfer-top">
        <b>{money(t.amount)} · {plans[t.plan].name}</b>
        <span className="muted small">{paidWith[t.via] ?? t.via} · sent {fullDay(new Date(t.created_at).toISOString())}</span>
      </div>
      <div className="xfer-who">
        <span><b>{t.gone ? "Deleted account" : t.name || "No name"}</b>{!t.gone && <> · {t.email ?? t.phone ?? t.user_id}</>}</span>
        {(t.twins ?? 0) > 0 && <span className="note-warn small">Another upload from this student for the same amount within a day. Check it isn&apos;t the same payment twice.</span>}
        {t.status !== "pending" && t.decided_at && <span className="muted small">{t.status === "approved" ? "Approved" : "Turned down"} {fullDay(new Date(t.decided_at).toISOString())}, {new Date(t.decided_at).toLocaleTimeString("en-GB", { hour: "2-digit", minute: "2-digit", timeZone: "Asia/Karachi" })}{t.decided_name ? ` by ${t.decided_name}` : ""}.</span>}
        {t.reference && <span className="muted small">Reference: {t.reference}</span>}
        {t.status === "pending" && !t.gone && <span className="muted small">{running ? `Has a plan until ${day(new Date(t.plan_expires_at!).toISOString())}; approving adds ${plans[t.plan].days} days to it.` : `Approving opens ${plans[t.plan].days} days from today.`}</span>}
        {t.status === "rejected" && t.note && <span className="muted small">Reason given: {t.note}</span>}
      </div>
      {proof
        ? <a className="xfer-proof" href={proof} target="_blank" rel="noreferrer">{/* eslint-disable-next-line @next/next/no-img-element */}<img src={proof} alt="Payment screenshot" /></a>
        : <div className="xfer-acts"><button type="button" className="dpill light small" disabled={busy === "proof"} onClick={show}>{busy === "proof" ? "Opening…" : "View screenshot"}</button></div>}
      {err && <p className="note-bad" role="alert">{err}</p>}
      {t.status === "approved" && t.decided_at && Date.now() - t.decided_at < 15 * 60_000 && (
        <div className="xfer-acts">
          <button type="button" className="dpill light small" disabled={!!busy} onClick={() => { setBusy("undo"); undoTransfer(t.id).then(onDone, (e) => { setErr(friendlyError(e)); setBusy(""); }); }}>{busy === "undo" ? "Undoing…" : "Undo approval"}</button>
        </div>
      )}
      {t.status === "pending" && !no && !sure && (
        <div className="xfer-acts">
          <button type="button" className="dpill dark small" disabled={!!t.gone} onClick={() => { setSure(true); if (!proof) show(); }}>Approve</button>
          <button type="button" className="dpill light small" onClick={() => setNo(true)}>Not accepted</button>
        </div>
      )}
      {sure && (
        <div className="xfer-acts">
          <span className="small">Open {plans[t.plan].name} for {t.name || "this student"}?</span>
          <button type="button" className="dpill dark small" disabled={!!busy} onClick={() => decide(true)}>{busy === "yes" ? "Approving…" : "Yes, approve"}</button>
          <button type="button" className="dpill light small" disabled={!!busy} onClick={() => setSure(false)}>Cancel</button>
        </div>
      )}
      {no && (
        <div className="xfer-no">
          <label className="fld">
            <span>Reason the student will see</span>
            <textarea id={`no-${t.id}`} value={note} maxLength={300} placeholder="For example: the amount received was Rs. 799, not Rs. 1,999." onChange={(e) => setNote(e.target.value)} />
          </label>
          <div className="xfer-acts">
            <button type="button" className="dpill danger small" disabled={!!busy || note.trim().length < 3} onClick={() => decide(false)}>{busy === "no" ? "Saving…" : "Mark as not accepted"}</button>
            <button type="button" className="dpill light small" disabled={!!busy} onClick={() => setNo(false)}>Cancel</button>
          </div>
        </div>
      )}
    </article>
  );
}
