import Logo from "@/components/Logo";
import ThemeToggle from "@/components/ThemeToggle";
import { ExamMark, SubjectMark } from "@/components/Marks";
import TrackMark from "@/components/experiment4/TrackMark";
import Try from "@/components/experiment10/Try";
import I from "@/components/experiment10/I";
import { B, price } from "@/components/experiment10/data";
import { tracks } from "@/lib/catalogue";
import { medicalFaqs } from "@/lib/area-pages";
import { bankSize } from "@/lib/public";
import { site } from "@/lib/site";

/* Experiment 10, the landing page: one promise, one question to try, the two areas, three steps, three prices and
   five answers. One button everywhere: Start free. */
const medical = tracks.find((t) => t.id === "medical")!;
const doctors = tracks.find((t) => t.id === "doctors");
const FAQ = ["Is it free?", "Where do the questions come from?", "Which tests do you cover?", "How do I pay?", "Does it work on a phone?"];
const faqs = medicalFaqs().filter((f) => FAQ.includes(f.q));
const MARK: Record<string, string> = { mdcat: "mdcat", nums: "nums", aku: "aku", "fsc-med": "fsc1", "etea-med": "etea" };

export default function Landing() {
  return (
    <div className="l10" id="top">
      <header className="bar10">
        <div className="w10 bar10-in">
          <Logo href={`${B}`} size={24} />
          <nav aria-label="Main" className="bar10-mid">
            <a href="#exams">Exams</a>
            <a href="#how">How it works</a>
            <a href="#pricing">Pricing</a>
          </nav>
          <div className="bar10-end">
            <ThemeToggle />
            <a className="bar10-sign" href={`${B}/signin`}>Sign in</a>
            <a className="b10 b10-ink" href={`${B}/signin`}>Start free</a>
          </div>
        </div>
      </header>

      <main>
        <section className="hero10">
          <div className="w10 hero10-in">
            <div className="hero10-copy">
              <p className="kick10"><span />MDCAT 2027 practice is open</p>
              <h1>Get into medical college, <em>one question at a time.</em></h1>
              <p className="lead10">MCQs for MDCAT, NUMS and AKU, each with a clear explanation. Practice a little every day and see exactly where you stand.</p>
              <div className="hero10-cta">
                <a className="b10 b10-blue b10-big" href={`${B}/signin`}>Start free<I n="arrow" size={18} w={2.2} /></a>
                <span>100 questions free. No card needed.</span>
              </div>
            </div>
            <Try q={medical.sample} exam="PMDC MDCAT" />
          </div>
        </section>

        <section id="exams" className="s10">
          <div className="w10">
            <h2 className="h10">Choose your exam</h2>
            <div className="ex10">
              <a className="ex10-card open" href={`${B}/signin`} style={{ ["--c" as string]: medical.colour }}>
                <div className="ex10-head">
                  <i><TrackMark id="medical" size={24} /></i>
                  <div><h3>{medical.name}</h3><p>{medical.who}</p></div>
                  <em>Open</em>
                </div>
                <ul>
                  {medical.exams.filter((e) => e.live).map((e) => (
                    <li key={e.id}><span><ExamMark id={MARK[e.id] ?? "mdcat"} size={18} /></span>{e.name}</li>
                  ))}
                </ul>
                <div className="ex10-foot"><b>{bankSize}</b> questions<span className="ex10-go">Start<I n="arrow" size={16} w={2.2} /></span></div>
              </a>
              {doctors && (
                <div className="ex10-card" style={{ ["--c" as string]: doctors.colour }}>
                  <div className="ex10-head">
                    <i><TrackMark id="doctors" size={24} /></i>
                    <div><h3>{doctors.name}</h3><p>{doctors.who}</p></div>
                    <em>Soon</em>
                  </div>
                  <ul>
                    {doctors.exams.map((e) => <li key={e.id}><span className="dot" />{e.name}</li>)}
                  </ul>
                  <div className="ex10-foot">Being written by subject<span className="ex10-go mute">Opening soon</span></div>
                </div>
              )}
            </div>
          </div>
        </section>

        <section id="how" className="s10">
          <div className="w10">
            <h2 className="h10">How it works</h2>
            <ol className="how10">
              <li>
                <div className="how10-art" aria-hidden="true">
                  <span className="pick on"><ExamMark id="mdcat" size={16} />PMDC MDCAT</span>
                  <span className="pick"><ExamMark id="nums" size={16} />NUMS MDCAT</span>
                  <span className="pick"><ExamMark id="aku" size={16} />AKU test</span>
                </div>
                <b>1. Pick your exam</b>
                <p>We set up the right chapters and paper pattern for it.</p>
              </li>
              <li>
                <div className="how10-art" aria-hidden="true">
                  <span className="mini"><SubjectMark subject="Biology" size={16} /><s style={{ ["--w" as string]: 0.78 }} /></span>
                  <span className="mini"><SubjectMark subject="Chemistry" size={16} /><s style={{ ["--w" as string]: 0.6 }} /></span>
                  <span className="mini good"><I n="check" size={14} w={2.6} />Ascending limb</span>
                </div>
                <b>2. Practice daily</b>
                <p>Short sets by chapter. Every answer is explained.</p>
              </li>
              <li>
                <div className="how10-art" aria-hidden="true">
                  <span className="ring" style={{ ["--p" as string]: 146 / 180 }}><b>146</b><small>/180</small></span>
                </div>
                <b>3. Sit full mocks</b>
                <p>The real length and clock, with your score by subject.</p>
              </li>
            </ol>
          </div>
        </section>

        <section id="pricing" className="s10">
          <div className="w10">
            <h2 className="h10">Simple pricing</h2>
            <p className="subh10">One price for MDCAT, NUMS and AKU together. Nothing renews by itself.</p>
            <div className="pr10">
              <div className="pr10-card">
                <h3>Free</h3>
                <p className="pr10-price">Rs. 0</p>
                <ul><li>100 questions</li><li>One mini mock</li><li>Every answer explained</li></ul>
                <a className="b10 b10-soft" href={`${B}/signin`}>Start free</a>
              </div>
              <div className="pr10-card">
                <h3>1 month</h3>
                <p className="pr10-price">Rs. {price.monthly}</p>
                <ul><li>The whole bank</li><li>Full mocks and past papers</li><li>Your mistakes, saved</li></ul>
                <a className="b10 b10-soft" href={`${B}/plans`}>Choose</a>
              </div>
              <div className="pr10-card best">
                <h3>3 months <em>Best value</em></h3>
                <p className="pr10-price">Rs. {price.three}</p>
                <ul><li>Everything in 1 month</li><li>Up to the exam season</li><li>Rs. 666 a month</li></ul>
                <a className="b10 b10-blue" href={`${B}/plans?plan=season`}>Choose</a>
              </div>
            </div>
          </div>
        </section>

        <section id="faq" className="s10">
          <div className="w10 faq10-wrap">
            <h2 className="h10">Questions</h2>
            <div className="faq10">
              {faqs.map((f) => (
                <details key={f.q}>
                  <summary>{f.q}<I n="plus" size={18} /></summary>
                  <p>{f.a}</p>
                </details>
              ))}
            </div>
          </div>
        </section>

        <section className="s10">
          <div className="w10">
            <div className="end10">
              <h2>Your first 100 questions are free.</h2>
              <a className="b10 b10-white b10-big" href={`${B}/signin`}>Start free<I n="arrow" size={18} w={2.2} /></a>
            </div>
          </div>
        </section>
      </main>

      <footer className="foot10">
        <div className="w10 foot10-in">
          <Logo href={`${B}`} size={20} />
          <nav aria-label="Footer">
            <a href="/about">About</a>
            <a href="/guides">Guides</a>
            <a href="/contact">Contact</a>
            <a href="/terms">Terms</a>
            <a href="/privacy">Privacy</a>
          </nav>
          <small>© {new Date().getFullYear()} {site.name}</small>
        </div>
      </footer>
    </div>
  );
}
