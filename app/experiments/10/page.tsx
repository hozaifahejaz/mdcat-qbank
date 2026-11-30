import { ExamMark, SubjectMark } from "@/components/Marks";
import TrackMark from "@/components/experiment4/TrackMark";
import Try from "@/components/experiment10/Try";
import I from "@/components/experiment10/I";
import { Bar, End, Faq, Foot, Prices } from "@/components/experiment10/Public";
import { B } from "@/components/experiment10/data";
import { tracks } from "@/lib/catalogue";
import { medicalFaqs } from "@/lib/area-pages";
import { bankSize } from "@/lib/public";

/* Experiment 10, the landing page: one promise, one question to try, the two areas, three steps, three prices and
   five answers. One button everywhere: Start free. */
const medical = tracks.find((t) => t.id === "medical")!;
const doctors = tracks.find((t) => t.id === "doctors");
const FAQ = ["Is it free?", "Where do the questions come from?", "Which tests do you cover?", "How do I pay?", "Does it work on a phone?"];
const faqs = medicalFaqs().filter((f) => FAQ.includes(f.q));
const PAGE: Record<string, { mark: string; href?: string }> = {
  mdcat: { mark: "mdcat", href: `${B}/mdcat` }, nums: { mark: "nums", href: `${B}/nums` }, aku: { mark: "aku", href: `${B}/aku` }, "fsc-med": { mark: "fsc1" },
};

export default function Landing() {
  return (
    <div className="l10" id="top">
      <Bar />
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
              <div className="ex10-card open" style={{ ["--c" as string]: medical.colour }}>
                <div className="ex10-head">
                  <i><TrackMark id="medical" size={24} /></i>
                  <div><h3>{medical.name}</h3><p>{medical.who}</p></div>
                  <em>Open</em>
                </div>
                <ul>
                  {medical.exams.filter((e) => e.live).map((e) => {
                    const p = PAGE[e.id] ?? { mark: "mdcat" };
                    const inner = <><span><ExamMark id={p.mark} size={18} /></span>{e.name}{p.href && <I n="chev" size={16} />}</>;
                    return <li key={e.id}>{p.href ? <a href={p.href}>{inner}</a> : <div>{inner}</div>}</li>;
                  })}
                </ul>
                <div className="ex10-foot"><b>{bankSize}</b> questions<a className="ex10-go" href={`${B}/signin`}>Start free<I n="arrow" size={16} w={2.2} /></a></div>
              </div>
              {doctors && (
                <a className="ex10-card" href={`${B}/doctors`} style={{ ["--c" as string]: doctors.colour }}>
                  <div className="ex10-head">
                    <i><TrackMark id="doctors" size={24} /></i>
                    <div><h3>{doctors.name}</h3><p>{doctors.who}</p></div>
                    <em>Soon</em>
                  </div>
                  <ul>
                    {doctors.exams.map((e) => <li key={e.id}><div><span className="dot" />{e.name}</div></li>)}
                  </ul>
                  <div className="ex10-foot">Being written by subject<span className="ex10-go">See what&apos;s coming<I n="arrow" size={16} w={2.2} /></span></div>
                </a>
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
            <Prices />
          </div>
        </section>

        <Faq items={faqs} />
        <End />
      </main>
      <Foot />
    </div>
  );
}
