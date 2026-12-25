import Question from "@/components/public/Question";
import { MEMORY } from "@/lib/deck-memory";
import type { PublicQuestion } from "@/lib/public";

/* Submit sits under the options on every screen, as in the app's question screen; the foot's main button moves on
   (and, with an answer picked, checks it first). */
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
        <span data-qz-info>{n} questions · answers explained</span>
        <b>{title}</b>
        <button type="button" className="x3-btn x3-blue" data-qz-open>Start</button>
        <button type="button" className="qz-anew" data-qz-anew hidden>Start over</button>
      </div>
      <div className="qz-top">
        <button type="button" className="qz-exit" data-qz-exit aria-label="Close the questions">Exit</button>
        <p><b>{title}</b> <span data-qz-count>Question 1 of {n}</span></p>
        {/* Filled by the script when this device remembers an earlier visit (lib/deck-memory.ts). */}
        <p className="qz-last" data-qz-last hidden />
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
        <span className="qz-hint">Pick an answer, then press Submit.</span>
        <button type="button" className="qz-pal" data-qz-pal aria-label="Navigator">Navigator</button>
        <button type="button" className="x3-btn x3-blue" data-qz-main>Next question</button>
      </div>
      <div className="qz-done" hidden>
        <p className="qz-score"><b data-qz-score>0</b> <span>of {n} right</span></p>
        <p data-qz-line></p>
        <div className="qz-acts">
          <a className="x3-btn x3-blue x3-big" href={more.href}>{more.label}</a>
          <button type="button" className="x3-btn hm-ghost x3-big" data-qz-wrong hidden>See your wrong answers</button>
          <button type="button" className="x3-btn hm-ghost x3-big" data-qz-again>Try again</button>
        </div>
      </div>
      <button type="button" className="qz-scrim" data-qz-close aria-label="Close" tabIndex={-1} />
      <script dangerouslySetInnerHTML={{ __html: DECK }} />
    </section>
  );
}

const DECK = `(function(){${MEMORY}var s=document.currentScript,r=s&&s.closest("[data-qz]");if(!r||r.dataset.on)return;r.dataset.on=1;r.classList.add("js");
var cards=[].slice.call(r.querySelectorAll(".qz-cards .pq")),go=[].slice.call(r.querySelectorAll("[data-qz-go]")),N=cards.length,cur=0,sel=[],ok=[],done=[],rev=null;
var main=r.querySelector("[data-qz-main]"),prev=r.querySelector("[data-qz-prev]"),count=r.querySelector("[data-qz-count]"),hint=r.querySelector(".qz-hint"),fin=r.querySelector(".qz-done"),nav=r.querySelector(".qz-nav"),bar=r.querySelector("[data-qz-bar]");
var sub=r.querySelector("[data-qz-submit]"),subW=sub.parentNode,palB=r.querySelector("[data-qz-pal]"),ph=window.matchMedia("(max-width: 640px)");
function verdict(c,a,s){var v=c.querySelector(".qz-verdict"),d=c.querySelector("details");if(!v){v=document.createElement("div");c.insertBefore(v,d)}var g=s===a;v.className="qz-verdict "+(g?"right":"wrong");v.innerHTML="<b>"+(g?"Correct":s==null?"Not answered":"Incorrect")+"</b> "+(g?"":"<span>Correct answer <b>"+"ABCDE".charAt(a)+"</b></span>")}
var M=mem("quiz"),D=M.d,qid=cards.map(function(c){return c.querySelector("ol.pick").dataset.q}),wrB=r.querySelector("[data-qz-wrong]"),anB=r.querySelector("[data-qz-anew]"),info=r.querySelector("[data-qz-info]"),lastP=r.querySelector("[data-qz-last]");D.n=r.getAttribute("aria-label");
function keep(){var s={},d=[];qid.forEach(function(q,i){if(sel[i]!=null)s[q]=sel[i];if(done[i])d.push(q)});D.s=s;D.d=d;D.c=cur;M.put()}
function score(){return D.l?D.l.n+" of "+D.l.of+" right last time":""}
function card(){var n=done.filter(Boolean).length,go=n&&!D.f;openB.textContent=go?"Continue":"Start";anB.hidden=!go;info.textContent=go?n+" of "+N+" answered":score()||N+" questions \u00b7 answers explained"}
var openB=r.querySelector("[data-qz-open]"),exitB=r.querySelector("[data-qz-exit]"),pushed=0;
function full(o){r.classList.toggle("full",o);document.documentElement.classList.toggle("qz-full",o);if(o){r.scrollTop=0;if(!pushed){try{history.pushState({qz:1},"");pushed=1}catch(e){}}}else sheet(false)}
window.addEventListener("popstate",function(){if(r.classList.contains("full")){pushed=0;full(false);card()}});
function sheet(o){r.classList.toggle("sheet",o);document.body.classList.toggle("qz-open",o);if(o){var g=r.querySelector(".qz-nav [aria-current]");if(g)g.scrollIntoView({block:"nearest"})}}

function btns(i){return [].slice.call(cards[i].querySelectorAll("ol.pick button"))}
function show(i){cur=i;cards.forEach(function(c,k){c.classList.toggle("on",k===i)});go.forEach(function(g,k){if(k===i)g.setAttribute("aria-current","step");else g.removeAttribute("aria-current")});
count.textContent="Question "+(i+1)+" of "+N;bar.style.width=(i+1)/N*100+"%";prev.disabled=i===0;if(nav.scrollWidth>nav.clientWidth)nav.scrollLeft+=go[i].getBoundingClientRect().left-nav.getBoundingClientRect().left-nav.clientWidth/2+18;
if(done[i]){main.disabled=false;main.textContent=i<N-1?"Next question":"See your score";hint.textContent=ok[i]?"Right.":"Not quite. Read why below."}
else{hint.textContent="Pick an answer, then press Submit."}
subW.hidden=!!done[i];sub.disabled=sel[i]==null;if(!done[i]){main.disabled=false;main.textContent=i<N-1?(ph.matches?"Next":"Next question"):"See your score"}if(ph.matches&&main.textContent==="Next question")main.textContent="Next";if(rev)main.textContent=rev.indexOf(i)<rev.length-1?(ph.matches?"Next":"Next wrong answer"):"Back to your score"}
function pick(i,k){if(done[i])return;sel[i]=k;btns(i).forEach(function(b,j){b.classList.toggle("on",j===k)});show(i);keep()}
function grade(i){var a=+cards[i].querySelector("ol.pick").dataset.a,bs=btns(i);done[i]=1;ok[i]=sel[i]===a;
bs.forEach(function(b,j){b.classList.remove("on");if(j===a)b.classList.add("right");else if(j===sel[i])b.classList.add("wrong");b.disabled=true});
cards[i].classList.add("checked");verdict(cards[i],a,sel[i]);var d=cards[i].querySelector("details");if(d)d.open=true;go[i].classList.add(ok[i]?"right":"wrong")}
function check(i){grade(i);show(i);D.f=0;M.work(qid[i],sel[i]);keep()}
function finish(){lastP.hidden=true;var n=ok.filter(Boolean).length,bad=done.filter(Boolean).length-n;rev=null;wrB.hidden=!bad;wrB.textContent=bad===1?"See your wrong answer":"See your "+bad+" wrong answers";if(done.some(Boolean)){D.l={n:n,of:N};D.f=1;M.put()}count.textContent="Your score";bar.style.width="100%";go.forEach(function(g){g.removeAttribute("aria-current")});r.classList.add("over");fin.hidden=false;r.querySelector("[data-qz-score]").textContent=n;
r.querySelector("[data-qz-line]").textContent=n===N?"Every one right. The full bank has many more like these.":n>=N/2?"A good start. Keep practicing to lock it in.":"Read the explanations again, then keep practicing."}
function top(){if(r.classList.contains("full")){r.scrollTop=0;return}if(r.getBoundingClientRect().top<70)r.scrollIntoView({block:"start"})}
function reset(){sel=[];ok=[];done=[];rev=null;lastP.hidden=true;D.s={};D.d=[];D.c=0;D.f=0;M.put();r.classList.remove("over");fin.hidden=true;cards.forEach(function(c,i){c.classList.remove("checked");var v=c.querySelector(".qz-verdict");if(v)v.remove();var d=c.querySelector("details");if(d)d.open=false;btns(i).forEach(function(b){b.className="";b.disabled=false})});go.forEach(function(g){g.className=""});show(0)}
r.addEventListener("click",function(e){var t=e.target.closest("button");if(!t||!r.contains(t))return;
if(t.closest("ol.pick")){var c=t.closest(".pq");pick(cards.indexOf(c),btns(cards.indexOf(c)).indexOf(t));return}
if(t===openB){full(true);return}
if(t===anB||t.hasAttribute("data-qz-fresh")){reset();card();return}
if(t===wrB){rev=[];done.forEach(function(d,i){if(d&&!ok[i])rev.push(i)});r.classList.remove("over");fin.hidden=true;show(rev[0]);top();return}
if(t===exitB){if(pushed)history.back();else full(false);return}
if(t.hasAttribute("data-qz-close")){sheet(false);return}
if(t===palB){sheet(true);return}
if(t===sub){if(sel[cur]!=null&&!done[cur])check(cur);return}
if(t.hasAttribute("data-qz-go")){rev=null;var w=r.classList.contains("sheet");sheet(false);r.classList.remove("over");fin.hidden=true;show(+t.dataset.qzGo);if(w)top();return}
if(t===prev){var b0=rev?rev[rev.indexOf(cur)-1]:cur-1;if(b0>=0)show(b0);return}
if(t===main&&rev){var n0=rev[rev.indexOf(cur)+1];if(n0==null)finish();else show(n0);top();return}
if(t===main){if(!done[cur]&&sel[cur]!=null){check(cur)}else if(cur<N-1){show(cur+1);top()}else{finish();top()}return}
if(t.hasAttribute("data-qz-again"))reset()});
r.addEventListener("keydown",function(e){if(e.target.closest("input,textarea,summary"))return;var k=e.key.toUpperCase(),m="ABCD".indexOf(k);if(m<0&&/^[1-4]$/.test(k))m=+k-1;
if(m>=0&&m<btns(cur).length&&!r.classList.contains("over")){pick(cur,m);e.preventDefault()}else if(e.key==="Enter"&&e.target.tagName!=="A"&&!e.target.closest("ol.pick")&&e.target!==main){main.click();e.preventDefault()}});
if(ph.addEventListener)ph.addEventListener("change",function(){if(!ph.matches&&r.classList.contains("full")){if(pushed)history.back();else full(false)}sheet(false);if(!r.classList.contains("over"))show(cur)});
document.addEventListener("keydown",function(e){if(e.key==="Escape"&&r.classList.contains("sheet"))sheet(false)});
/* Carry on from where this device left off. */
var S=D.s||{},G=D.d||[],from=0;if(!D.f&&G.length){qid.forEach(function(q,i){if(S[q]==null)return;sel[i]=S[q];if(G.indexOf(q)>=0)grade(i);else{var b=btns(i)[sel[i]];if(b)b.classList.add("on")}});from=Math.min(N-1,D.c||0)}
show(from);card();if(G.length&&!D.f){lastP.innerHTML="<span>Carrying on where you left off.</span><button type=button data-qz-fresh>Start over</button>";lastP.hidden=false}else if(D.l){lastP.textContent=score();lastP.hidden=false}
})()`;
