"use client";

import { useEffect, useRef, useState } from "react";
import AppShell from "@/components/app/AppShell";
import Empty from "@/components/app/Empty";
import TestPlayer from "@/components/test/TestPlayer";
import { ApiError } from "@/lib/api";
import { friendlyError } from "@/lib/auth";
import { go } from "@/components/Nav";
import { type OpenAttempt, getOpenAttempt, readTestHref, startTest } from "@/lib/study";
import { keepOpen, keptOpen } from "@/lib/open-copy";

type State =
  | { kind: "loading" }
  | { kind: "ready"; attempt: OpenAttempt; note: string }
  | { kind: "problem"; title: string; text: string; pass: boolean; resume?: string };

/* /test?id=… sits or resumes a saved test. /test?kind=practice|timed|mock|mini-mock|past-paper plus what to ask
   (subject, chapters, topic, count, from, ids, mock, paper, title) starts one on the server first, then swaps the
   address for its id, so a refresh or another device picks up the same test. */
export default function TestScreen() {
  const [state, setState] = useState<State>({ kind: "loading" });
  const once = useRef(false);

  useEffect(() => {
    // Starting a test writes to the server, so it must run once even when React mounts twice in development.
    if (once.current) return;
    once.current = true;
    (async () => {
      const params = new URLSearchParams(window.location.search);
      let id = params.get("id");
      let note = "";
      try {
        if (!id) {
          // /test opened bare (a bookmark, a typed address) names no set to start: go and pick one.
          if (![...params.keys()].length) return go("/practice", true);
          const started = await startTest(readTestHref(window.location.search));
          id = started.id;
          if (started.short) note = `Only ${started.count} question${started.count === 1 ? "" : "s"} match what you picked, so this set has ${started.count}.`;
          window.history.replaceState(null, "", `/test?id=${encodeURIComponent(id)}`);
          if (started.attempt.items.length) { keepOpen(started.attempt); return setState({ kind: "ready", attempt: started.attempt, note }); }
        }
        let a: Awaited<ReturnType<typeof getOpenAttempt>>;
        try {
          a = await getOpenAttempt(id);
        } catch (e) {
          // Offline: a reload of a test opened in this tab carries on from this tab's copy (answers picked offline
          // come back from the device in the player, and are sent once the connection is back).
          const kept = e instanceof ApiError && e.status === 0 ? keptOpen(id) : null;
          if (!kept) throw e;
          a = kept;
          note = "You're offline. Your answers are kept on this device and sent when you're back online.";
        }
        if ("finished" in a) return go(`/review?id=${encodeURIComponent(a.id)}`, true);
        keepOpen(a);
        if (!a.items.length) return setState({ kind: "problem", title: "These questions were taken down", text: "They're being fixed after a report. Start a new set from Practice.", pass: false });
        setState({ kind: "ready", attempt: a, note });
      } catch (e) {
        const code = e instanceof ApiError ? e.code : "";
        setState({
          kind: "problem",
          title: code === "open_test" ? "You have a test running" : code === "needs_pass" ? "This needs a paid plan" : code === "empty" ? "No questions match that" : code === "not_ready" ? "Not ready yet" : code === "daily_limit" ? "That's today's new questions"  : code === "not_found" ? "We couldn't find that test" : "This test didn't open",
          text: friendlyError(e),
          pass: code === "needs_pass" || (code === "empty" && /upgrade/i.test(friendlyError(e))),
          resume: code === "open_test" && e instanceof ApiError && typeof e.extra.attempt === "string" ? e.extra.attempt : undefined,
        });
      }
    })();
  }, []);

  if (state.kind === "problem") {
    return (
      <AppShell title="Test">
        {() => (
          <div className="dgrid narrow">
            <section className="dcard panel">
              <Empty title={state.title} text={state.text}>
                <div className="hello-ctas">
                  {state.pass && <a className="dpill dark small" href="/pricing">See plans</a>}
                  {state.resume && <a className="dpill dark small" href={`/test?id=${encodeURIComponent(state.resume)}`}>Go to that test</a>}
                  {!state.resume && <a className={`dpill ${state.pass ? "light" : "dark"} small`} href="/practice">Create a test</a>}
                  <a className="dpill light small" href="/dashboard">Back to dashboard</a>
                </div>
              </Empty>
            </section>
          </div>
        )}
      </AppShell>
    );
  }
  return <AppShell bare>{(user) => state.kind === "ready" && <TestPlayer user={user} attempt={state.attempt} note={state.note} />}</AppShell>;
}
