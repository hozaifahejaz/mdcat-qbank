import Question from "@/components/public/Question";
import type { PublicQuestion } from "@/lib/public";

/* A set of sample MCQs as a small question player (2026-12-01, Huzaifa: "a proper mcq system, not the whole page
   filled with mcqs"): one question at a time with a numbered strip above it, pick an option, check it, read why,
   then the next; a score at the end. Every question and explanation stays in the page for search engines and for a
   browser without script, which simply shows them one under another. The script below is the whole of it. */
export default function QuizDeck({ questions, title, more }: { questions: PublicQuestion[]; title: string; more: { label: string; href: string } }) {
  const n = questions.length;
  return (
    <section className={n > 12 ? "qz qz-long" : "qz"} data-qz aria-label={title}>
      {/* Phones: the page shows this card; Start opens the player full screen, questions only, as in the app. */}
      <div className="qz-launch">
        <span>{n} questions · answers explained</span>
        <b>{title}</b>
        <button type="button" className="x3-btn x3-blue" data-qz-open>Start</button>
      </div>
      <div className="qz-top">
        <button type="button" className="qz-exit" data-qz-exit aria-label="Close the questions">Exit</button>
        <p><b>{title}</b> <span data-qz-count>Question 1 of {n}</span></p>
        <div className="qz-bar" aria-hidden="true"><i data-qz-bar style={{ width: `${100 / n}%` }} /></div>
        {/* On a phone this row is hidden and opens as the Navigator sheet, as in the app's question screen. */}
        <div className="qz-row">
          <div className="qz-sheet-h"><b>Navigator</b><button type="button" className="qz-close" data-qz-close>Close</button></div>
          <ol className="qz-nav" aria-label="Questions">
            {questions.map((q, i) => <li key={q.id}><button type="button" data-qz-go={i} aria-label={`Question ${i + 1}`}>{i + 1}</button></li>)}
          </ol>
          <ul className="qz-legend" aria-hidden="true"><li><i className="right" />Correct</li><li><i className="wrong" />Incorrect</li><li><i />Not answered</li></ul>
        </div>
      </div>
      <div className="qz-cards">
        {questions.map((q, i) => <Question key={q.id} q={q} n={i + 1} />)}
      </div>
      <div className="qz-sub"><button type="button" className="qz-submit" data-qz-submit disabled>Submit</button></div>
      <div className="qz-foot">
        <button type="button" className="x3-btn hm-ghost" data-qz-prev>Previous</button>
        <span className="qz-hint">Pick an answer, then check it.</span>
        <button type="button" className="qz-pal" data-qz-pal aria-label="Navigator">Navigator</button>
        <button type="button" className="x3-btn x3-blue" data-qz-main>Check answer</button>
      </div>
      <div className="qz-done" hidden>
        <p className="qz-score"><b data-qz-score>0</b> <span>of {n} right</span></p>
        <p data-qz-line></p>
        <div className="qz-acts">
          <a className="x3-btn x3-blue x3-big" href={more.href}>{more.label}</a>
          <button type="button" className="x3-btn hm-ghost x3-big" data-qz-again>Try again</button>
        </div>
      </div>
      <button type="button" className="qz-scrim" data-qz-close aria-label="Close" tabIndex={-1} />
      <script dangerouslySetInnerHTML={{ __html: DECK }} />
    </section>
  );
}

const DECK = `(function(){var s=document.currentScript,r=s&&s.closest("[data-qz]");if(!r||r.dataset.on)return;r.dataset.on=1;r.classList.add("js");
var cards=[].slice.call(r.querySelectorAll(".qz-cards .pq")),go=[].slice.call(r.querySelectorAll("[data-qz-go]")),N=cards.length,cur=0,sel=[],ok=[],done=[];
var main=r.querySelector("[data-qz-main]"),prev=r.querySelector("[data-qz-prev]"),count=r.querySelector("[data-qz-count]"),hint=r.querySelector(".qz-hint"),fin=r.querySelector(".qz-done"),nav=r.querySelector(".qz-nav"),bar=r.querySelector("[data-qz-bar]");
var sub=r.querySelector("[data-qz-submit]"),subW=sub.parentNode,palB=r.querySelector("[data-qz-pal]"),ph=window.matchMedia("(max-width: 640px)");
function verdict(c,a,s){var v=c.querySelector(".qz-verdict"),d=c.querySelector("details");if(!v){v=document.createElement("div");c.insertBefore(v,d)}var g=s===a;v.className="qz-verdict "+(g?"right":"wrong");v.innerHTML="<b>"+(g?"Correct":s==null?"Not answered":"Incorrect")+"</b> <span>Correct answer <b>"+"ABCDE".charAt(a)+"</b></span>"}
var openB=r.querySelector("[data-qz-open]"),exitB=r.querySelector("[data-qz-exit]"),pushed=0;
function full(o){r.classList.toggle("full",o);document.documentElement.classList.toggle("qz-full",o);if(o){r.scrollTop=0;if(!pushed){try{history.pushState({qz:1},"");pushed=1}catch(e){}}}else sheet(false)}
window.addEventListener("popstate",function(){if(r.classList.contains("full")){pushed=0;full(false)}});
function sheet(o){r.classList.toggle("sheet",o);document.body.classList.toggle("qz-open",o);if(o){var g=r.querySelector(".qz-nav [aria-current]");if(g)g.scrollIntoView({block:"nearest"})}}

function btns(i){return [].slice.call(cards[i].querySelectorAll("ol.pick button"))}
function show(i){cur=i;cards.forEach(function(c,k){c.classList.toggle("on",k===i)});go.forEach(function(g,k){if(k===i)g.setAttribute("aria-current","step");else g.removeAttribute("aria-current")});
count.textContent="Question "+(i+1)+" of "+N;bar.style.width=(i+1)/N*100+"%";prev.disabled=i===0;if(nav.scrollWidth>nav.clientWidth)nav.scrollLeft+=go[i].getBoundingClientRect().left-nav.getBoundingClientRect().left-nav.clientWidth/2+18;
if(done[i]){main.disabled=false;main.textContent=i<N-1?"Next question":"See your score";hint.textContent=ok[i]?"Right.":"Not quite. Read why below."}
else{main.textContent="Check answer";main.disabled=sel[i]==null;hint.textContent="Pick an answer, then check it."}
subW.hidden=!!done[i];sub.disabled=sel[i]==null;if(ph.matches&&!done[i]){main.disabled=false;main.textContent=i<N-1?"Next":"See your score"}if(ph.matches&&main.textContent==="Next question")main.textContent="Next"}
function pick(i,k){if(done[i])return;sel[i]=k;btns(i).forEach(function(b,j){b.classList.toggle("on",j===k)});show(i)}
function check(i){var a=+cards[i].querySelector("ol.pick").dataset.a,bs=btns(i);done[i]=1;ok[i]=sel[i]===a;
bs.forEach(function(b,j){b.classList.remove("on");if(j===a)b.classList.add("right");else if(j===sel[i])b.classList.add("wrong");b.disabled=true});
cards[i].classList.add("checked");verdict(cards[i],a,sel[i]);var d=cards[i].querySelector("details");if(d)d.open=true;go[i].classList.add(ok[i]?"right":"wrong");show(i)}
function finish(){var n=ok.filter(Boolean).length;count.textContent="Your score";bar.style.width="100%";go.forEach(function(g){g.removeAttribute("aria-current")});r.classList.add("over");fin.hidden=false;r.querySelector("[data-qz-score]").textContent=n;
r.querySelector("[data-qz-line]").textContent=n===N?"Every one right. The full bank has many more like these.":n>=N/2?"A good start. Keep practicing to lock it in.":"Read the explanations again, then keep practicing."}
function top(){if(r.classList.contains("full")){r.scrollTop=0;return}if(r.getBoundingClientRect().top<70)r.scrollIntoView({block:"start"})}
function reset(){sel=[];ok=[];done=[];r.classList.remove("over");fin.hidden=true;cards.forEach(function(c,i){c.classList.remove("checked");var v=c.querySelector(".qz-verdict");if(v)v.remove();var d=c.querySelector("details");if(d)d.open=false;btns(i).forEach(function(b){b.className="";b.disabled=false})});go.forEach(function(g){g.className=""});show(0)}
r.addEventListener("click",function(e){var t=e.target.closest("button");if(!t||!r.contains(t))return;
if(t.closest("ol.pick")){var c=t.closest(".pq");pick(cards.indexOf(c),btns(cards.indexOf(c)).indexOf(t));return}
if(t===openB){full(true);return}
if(t===exitB){if(pushed)history.back();else full(false);return}
if(t.hasAttribute("data-qz-close")){sheet(false);return}
if(t===palB){sheet(true);return}
if(t===sub){if(sel[cur]!=null&&!done[cur])check(cur);return}
if(t.hasAttribute("data-qz-go")){var w=r.classList.contains("sheet");sheet(false);r.classList.remove("over");fin.hidden=true;show(+t.dataset.qzGo);if(w)top();return}
if(t===prev){if(cur>0)show(cur-1);return}
if(t===main){if(!done[cur]&&!ph.matches){if(sel[cur]!=null)check(cur)}else if(cur<N-1){show(cur+1);top()}else{finish();top()}return}
if(t.hasAttribute("data-qz-again"))reset()});
r.addEventListener("keydown",function(e){if(e.target.closest("input,textarea,summary"))return;var k=e.key.toUpperCase(),m="ABCD".indexOf(k);if(m<0&&/^[1-4]$/.test(k))m=+k-1;
if(m>=0&&m<btns(cur).length&&!r.classList.contains("over")){pick(cur,m);e.preventDefault()}else if(e.key==="Enter"&&e.target.tagName!=="A"&&!e.target.closest("ol.pick")&&e.target!==main){main.click();e.preventDefault()}});
if(ph.addEventListener)ph.addEventListener("change",function(){if(!ph.matches&&r.classList.contains("full")){if(pushed)history.back();else full(false)}sheet(false);show(cur)});
document.addEventListener("keydown",function(e){if(e.key==="Escape"&&r.classList.contains("sheet"))sheet(false)});
show(0)})()`;
