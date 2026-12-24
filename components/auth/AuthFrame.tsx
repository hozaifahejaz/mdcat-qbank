import Ahead from "@/components/Ahead";
import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import { site } from "@/lib/site";

type TopLink = { hint?: string; label: string; href: string };

/* The frame around every auth screen: logo home, theme switch, one helpful link, and an optional side panel
   that explains the account (and the two-device rule) before anyone signs up. */
export default function AuthFrame({ children, side = false, top }: { children: React.ReactNode; side?: boolean; top?: TopLink }) {
  return (
    <div className="auth">
      <header className="auth-wrap auth-top">
        <Logo href="/" />
        <div className="end">
          {top && (
            <span>
              {top.hint && <span className="hint muted">{top.hint} </span>}
              <a href={top.href}>{top.label}</a>
            </span>
          )}
          <ThemeToggle />
        </div>
      </header>
      <main className={`auth-wrap auth-main${side ? "" : " solo"}`}>
        {children}
        {side && <SidePanel />}
      </main>
      <Ahead />
      <footer className="auth-wrap auth-foot">
        {site.name} is independent and not affiliated with PMDC, NUMS or any university.
      </footer>
    </div>
  );
}

function SidePanel() {
  return (
    <aside className="auth-side" aria-label="What you get">
      <h2>One account, on your phone and laptop.</h2>
      <ul>
        <li>7 days of full access to start, then 100 free MCQs, with a full explanation on every one.</li>
        <li>Your progress, mocks and weak chapters follow you to either device.</li>
      </ul>
      <div className="devices-sketch" aria-hidden="true">
        <div className="lap"><i /><i /><i style={{ width: "60%" }} /></div>
        <div className="ph"><i /><i style={{ width: "70%" }} /></div>
      </div>
      {/* The new look's version of the sketch: a few product cards floating, like the landing page (app/auth.css). */}
      <div className="side-new" aria-hidden="true">
        <div className="sn-note">Revise Krebs cycle</div>
        <div className="sn-card sn-today">
          <b>Today&apos;s chapters</b>
          <span>Cell structure<em>65%</em></span><u><s style={{ width: "65%" }} /></u>
          <span>Chemical bonding<em>84%</em></span><u><s style={{ width: "84%" }} /></u>
        </div>
        <div className="sn-card sn-mock"><b>Next mock</b><small>Saturday · 180 MCQs</small></div>
      </div>
    </aside>
  );
}
