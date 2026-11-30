import TrackMark from "@/components/experiment4/TrackMark";
import I from "@/components/experiment10/I";
import Try from "@/components/experiment10/Try";
import { Bar, End, Faq, Foot, Head } from "@/components/experiment10/Public";
import { tracks } from "@/lib/catalogue";
import { trackPages } from "@/lib/track-pages";

/* Experiment 10, the doctors area: not open yet, so the page says what is coming, by exam and by subject, and lets
   a doctor try one question. */
const t = tracks.find((x) => x.id === "doctors")!;
const subjects = trackPages.doctors.subjects;
const NOTE: Record<string, string> = {
  fcps1: "Basic medical sciences, by speciality",
  pget: "Paper I basic sciences, Paper II the speciality",
  mdms: "Entry tests for MD and MS programmes",
  nle: "The licensing exam for foreign graduates",
};
const faqs = [
  { q: "When does it open?", a: "Soon. The banks are being written and checked now. Make a free account and you can start the day it opens." },
  { q: "Do I pay for every exam?", a: "No. You pay for your speciality, and the related exams (FCPS Part 1, PGET and MD or MS) come with it." },
  { q: "Does it work on a phone?", a: "Yes. It works in any browser, on any phone." },
];

export default function Doctors() {
  return (
    <div className="l10">
      <Bar at="exams" />
      <main>
        <Head kick="For doctors · opening soon" title="Residency exams, done properly." lead="Practice for FCPS Part 1, PGET, MD and MS tests and the NLE, by subject and by speciality.">
          <div className="hero10-cta"><a className="b10 b10-blue b10-big" href="/experiments/10/signin">Make a free account<I n="arrow" size={18} w={2.2} /></a><span>We&apos;ll be ready when you are.</span></div>
        </Head>

        <section className="s10">
          <div className="w10">
            <h2 className="h10">What&apos;s coming</h2>
            <div className="docs10">
              {t.exams.map((e) => (
                <div key={e.id} className="docs10-card" style={{ ["--c" as string]: t.colour }}>
                  <i><TrackMark id="doctors" size={20} /></i>
                  <b>{e.name}</b>
                  <small>{e.body}</small>
                  <p>{NOTE[e.id] ?? ""}</p>
                </div>
              ))}
            </div>
          </div>
        </section>

        <section className="s10">
          <div className="w10">
            <h2 className="h10">By subject</h2>
            <div className="chips10">
              {subjects.map((s) => <span key={s.name} style={{ ["--s" as string]: s.c }}><i />{s.name}</span>)}
            </div>
          </div>
        </section>

        <section className="s10">
          <div className="w10 trysec10">
            <div>
              <h2 className="h10">Try one</h2>
              <p className="subh10">A first look at the kind of question and explanation you&apos;ll get.</p>
            </div>
            <Try q={t.sample} exam={t.exams[0].name} />
          </div>
        </section>

        <Faq items={faqs} />
        <End title="Make your free account now." />
      </main>
      <Foot />
    </div>
  );
}
