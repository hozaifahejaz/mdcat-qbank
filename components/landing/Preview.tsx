/* The picture of the app under the home page's hero: one practice screen in a browser window, rising out of the
   bottom of the hero. A chapter list on the left, a question in the middle (the visitor's pick wrong, the right answer
   marked) and the reasons on the right: why the answer is right and why each other option isn't. On phones only the
   question and its reason show. Built in HTML, not an image, so it follows the light and dark theme. The question is
   one of the public samples (lib/public-data.json). */

const chapters = [
  ["Atomic structure", 35],
  ["Chemical bonding", 80],
  ["States of matter", 60],
  ["Chemical equilibrium", 20],
  ["Electrochemistry", 0],
  ["Thermochemistry", 0],
] as const;

const options = ["26", "29", "23", "30"];
const picked = 0;
const answer = 2;
const whyNot: [string, string][] = [
  ["A", "26 is the proton count, or the electrons in a neutral Fe atom."],
  ["B", "29 adds three electrons. A positive ion has lost them."],
  ["D", "30 is the number of neutrons (56 − 26)."],
];

const Tick = () => (
  <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>
);
const Cross = () => (
  <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" aria-hidden="true"><path d="M7 7l10 10M17 7 7 17" /></svg>
);

export default function Preview() {
  return (
    <div className="x8-pv" aria-hidden="true">
      <div className="x3-wrap">
        <div className="x8-pv-win">
          <div className="x8-pv-bar">
            <span className="x8-pv-dots"><i /><i /><i /></span>
            <span className="x8-pv-url">markhorprep.com/practice</span>
          </div>
          <div className="x8-pv-body">
            <aside className="x8-pv-side">
              <small>Chemistry</small>
              <ul>
                {chapters.map(([name, done], i) => (
                  <li key={name} className={i === 0 ? "on" : ""}>
                    <b>{name}</b>
                    <u><s style={{ width: `${done}%` }} /></u>
                  </li>
                ))}
              </ul>
            </aside>

            <div className="x8-pv-q">
              <div className="x8-pv-head"><small>Chemistry · Atomic structure</small><small>7 of 20</small></div>
              <u className="x8-pv-progress"><s /></u>
              <p className="x8-pv-stem">How many electrons are there in the ion <b>⁵⁶Fe³⁺</b> <span className="x8-pv-nw">(Z = 26)?</span></p>
              <div className="x8-pv-opts">
                {options.map((o, i) => (
                  <span key={o} className={i === answer ? "x8-pv-opt ok" : i === picked ? "x8-pv-opt no" : "x8-pv-opt"}>
                    <i>{"ABCD"[i]}</i>{o}
                    {i === answer && <em><Tick /></em>}
                    {i === picked && <em><Cross /></em>}
                  </span>
                ))}
              </div>
            </div>

            <div className="x8-pv-why">
              <div className="x8-pv-right">
                <b>Why C</b>
                <p>A neutral iron atom has 26 electrons. The 3+ charge means three are lost, so Fe³⁺ has 26 − 3 = 23.</p>
              </div>
              <ul className="x8-pv-not">
                {whyNot.map(([k, t]) => (
                  <li key={k}><i>{k}</i><span>{t}</span></li>
                ))}
              </ul>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
