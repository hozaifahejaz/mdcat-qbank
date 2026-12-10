import { Figure } from "@/components/test/Figure";
import { Blocks, isBlocks, StemText } from "@/lib/blocks";
import { script } from "@/lib/format";
import type { PublicQuestion } from "@/lib/public";
import { rich } from "@/lib/rich";

const letters = ["A", "B", "C", "D", "E"];

/* One sample question, readable without any script: the options, then the answer and its explanation behind a
   plain disclosure so a student can try it first. The whole text is in the page for search engines either way. */
export default function Question({ q, n }: { q: PublicQuestion; n: number }) {
  return (
    <article className="pq x3-card">
      <h3 className={q.stem.length > 160 || q.stem.includes("\n") ? "long" : undefined}><span data-nosnippet>Q{n}</span>{" "}<span className="pq-stem" {...script(q.stem)}><StemText text={q.stem} /></span></h3>
      <Figure svg={q.figure} />
      <ol className="pick" data-a={q.answer}>
        {q.options.map((o, i) => <li key={i}><button type="button"><b>{letters[i]}</b>{" "}<span {...script(o)}>{rich(o)}</span></button></li>)}
      </ol>
      <details>
        <summary>Show the answer and explanation</summary>
        <p className="ans"><b>Answer: {letters[q.answer]}.</b> {rich(q.options[q.answer])}</p>
        {isBlocks(q.why) ? <Blocks text={q.why} /> : <p {...script(q.why)}>{rich(q.why)}</p>}
        {Object.keys(q.wrong).length > 0 && (
          <ul>
            {q.options.map((_, i) => (q.wrong[String(i)] ? <li key={i}><b>{letters[i]} is wrong:</b> {rich(q.wrong[String(i)])}</li> : null))}
          </ul>
        )}
      </details>
      {n === 1 && <script dangerouslySetInnerHTML={{ __html: PICK }} />}
    </article>
  );
}

/* Tapping an option marks it right or wrong, shows the right one and opens the explanation. These pages carry no
   framework script, so this is the whole of it; without it the answer still opens from its own line. */
const PICK = `window.__pq||(window.__pq=1,document.addEventListener("click",function(e){var b=e.target.closest&&e.target.closest(".pq ol.pick button");if(!b||b.closest(".qz.js"))return;var ol=b.closest("ol"),bs=ol.querySelectorAll("button"),a=+ol.dataset.a;if(ol.dataset.done)return;ol.dataset.done=1;bs.forEach(function(x,i){if(i===a)x.classList.add("right");else if(x===b)x.classList.add("wrong");x.disabled=true});var d=ol.parentNode.querySelector("details");if(d)d.open=true}))`;
