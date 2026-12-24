import Question from "@/components/public/Question";
import { MEMORY } from "@/lib/deck-memory";
import type { PublicQuestion } from "@/lib/public";

/* A whole past paper in one question player (2026-12-02, Huzaifa: "one player with button to choose different
   subjects. not 4 players. and an option to do the whole paper mixed"). Every question is in the page once, in
   paper order; the tabs above the number strip pick a subject, or the whole paper with the subjects shuffled
   together. Answers carry over between tabs. Without script the questions simply show one under another. */
/* With one group (a single subject's page) there are no subject tabs and the questions stay in paper order.
   `exam` (minutes) adds a timed mode: the questions in paper order against the clock, answers hidden until the end
   or until time runs out, then scored like the real thing. `print` adds a print button and an answer key that only
   appears on paper. `pdf` adds a download button for the paper's PDF (lib/paper-pdfs.ts): beside Print on laptops, and
   under Start on the phone's card. */
export default function PaperDeck({ groups, title, more, all: allName = "Whole paper", exam, print, pdf }: { groups: { name: string; qs: PublicQuestion[] }[]; title: string; more: { label: string; href: string }; all?: string; exam?: number; print?: boolean; pdf?: string }) {
  const all = groups.flatMap((g) => g.qs.map((q) => ({ q, sub: g.name })));
  const n = all.length;
  return (
    <section className="qz qz-long pd" data-pd aria-label={title}>
      {/* Phones: the page shows this card; Start opens the player full screen, questions only, as in the app. */}
      <div className="qz-launch">
        <span data-qz-info>{n} questions · answers explained</span>
        <b>{title}</b>
        <button type="button" className="x3-btn x3-blue" data-qz-open>Start</button>
        <button type="button" className="qz-anew" data-qz-anew hidden>Start over</button>
        {pdf && <a className="x3-btn hm-ghost pd-dl" href={pdf} download>Download PDF</a>}
      </div>
      <div className="qz-top">
        <button type="button" className="qz-exit" data-qz-exit aria-label="Close the questions">Exit</button>
        <div className="pd-tabs" role="tablist" aria-label="Choose what to solve">
          <button type="button" role="tab" data-pd-tab="" aria-selected="true">{allName}<span>{n}</span></button>
          {groups.length > 1 && groups.map((g) => <button key={g.name} type="button" role="tab" data-pd-tab={g.name} aria-selected="false">{g.name}<span>{g.qs.length}</span></button>)}
        </div>
        {(exam || print || pdf) && (
          <div className="pd-tools">
            {exam && <button type="button" className="x3-btn hm-ghost" data-pd-exam={exam} aria-label={`Timed paper, ${exam} minutes`}>Timed<span className="pd-long">{"\u00a0"}paper,</span>{"\u00a0"}{exam} min</button>}
            <span className="pd-clock" data-pd-clock hidden></span>
            {print && <button type="button" className="x3-btn hm-ghost" data-pd-print>Print</button>}
            {pdf && <a className="x3-btn hm-ghost pd-dl" href={pdf} download>Download PDF</a>}
          </div>
        )}
        <p><b data-pd-title>{title}</b> <span data-qz-count>Question 1 of {n}</span></p>
        {/* Filled by the script when this device remembers an earlier visit (lib/deck-memory.ts). */}
        <p className="qz-last" data-qz-last hidden />
        <div className="qz-bar" aria-hidden="true"><i data-qz-bar style={{ width: `${100 / n}%` }} /></div>
        {/* One scrolling row of numbers that follows the question; "All" opens every number as a grid to jump from
            (2026-12-12: the full grid of 200+ numbers used to stand between the visitor and question 1). */}
        <div className="qz-row">
          <div className="qz-sheet-h"><b>Navigator</b><button type="button" className="qz-close" data-qz-close>Close</button></div>
          <ol className="qz-nav" aria-label="Questions">
            {all.map((x, i) => <li key={x.q.id}><button type="button" data-qz-go={i} aria-label={`Question ${i + 1}`}>{i + 1}</button></li>)}
          </ol>
          {n > 60 && <button type="button" className="qz-all" data-qz-all aria-expanded="false">All</button>}
          <ul className="qz-legend" aria-hidden="true"><li><i className="right" />Correct</li><li><i className="wrong" />Incorrect</li><li><i />Not answered</li></ul>
        </div>
      </div>
      <div className="qz-cards">
        {all.map((x, i) => <div key={x.q.id} className="pd-q" data-sub={x.sub}><Question q={x.q} n={i + 1} /></div>)}
      </div>
      <div className="qz-sub"><button type="button" className="qz-submit" data-qz-submit disabled>Submit</button></div>
      <div className="qz-foot">
        <button type="button" className="x3-btn hm-ghost" data-qz-prev>Previous</button>
        <span className="qz-hint">Pick an answer, then check it.</span>
        <button type="button" className="qz-pal" data-qz-pal aria-label="Navigator">Navigator</button>
        <button type="button" className="x3-btn x3-blue" data-qz-main>Check answer</button>
      </div>
      <div className="qz-done" hidden>
        <p className="qz-score"><b data-qz-score>0</b> <span data-pd-of>of {n} right</span></p>
        <p data-qz-line></p>
        <div className="qz-acts">
          <a className="x3-btn x3-blue x3-big" href={more.href}>{more.label}</a>
          <button type="button" className="x3-btn hm-ghost x3-big" data-qz-wrong hidden>See your wrong answers</button>
          <button type="button" className="x3-btn hm-ghost x3-big" data-qz-again>Try again</button>
        </div>
      </div>
      {print && (
        <div className="pd-key">
          <h3>Answer key</h3>
          <ol>{all.map((x) => <li key={x.q.id}>{"ABCD"[x.q.answer]}</li>)}</ol>
        </div>
      )}
      <button type="button" className="qz-scrim" data-qz-close aria-label="Close" tabIndex={-1} />
      <script dangerouslySetInnerHTML={{ __html: DECK }} />
    </section>
  );
}

const DECK = `(function(){${MEMORY}var s=document.currentScript,r=s&&s.closest("[data-pd]");if(!r||r.dataset.on)return;r.dataset.on=1;r.classList.add("js");
var cards=[].slice.call(r.querySelectorAll(".qz-cards .pq")),subs=cards.map(function(c){return c.parentNode.dataset.sub}),nav=r.querySelector(".qz-nav"),tabs=[].slice.call(r.querySelectorAll("[data-pd-tab]"));
var main=r.querySelector("[data-qz-main]"),prev=r.querySelector("[data-qz-prev]"),count=r.querySelector("[data-qz-count]"),hint=r.querySelector(".qz-hint"),fin=r.querySelector(".qz-done"),of=r.querySelector("[data-pd-of]"),ttl=r.querySelector("[data-pd-title]"),base=ttl.textContent;
var L=[],go=[],cur=0,sel=[],ok=[],done=[],mode="",rev=null,ex=0,tick=0,left=0,exB=r.querySelector("[data-pd-exam]"),clock=r.querySelector("[data-pd-clock]"),prB=r.querySelector("[data-pd-print]"),bar=r.querySelector("[data-qz-bar]"),allB=r.querySelector("[data-qz-all]");
var sub=r.querySelector("[data-qz-submit]"),subW=sub.parentNode,palB=r.querySelector("[data-qz-pal]"),ph=window.matchMedia("(max-width: 640px)");
function verdict(c,a,s){var v=c.querySelector(".qz-verdict"),d=c.querySelector("details");if(!v){v=document.createElement("div");c.insertBefore(v,d)}var g=s===a;v.className="qz-verdict "+(g?"right":"wrong");v.innerHTML="<b>"+(g?"Correct":s==null?"Not answered":"Incorrect")+"</b> <span>Correct answer <b>"+"ABCDE".charAt(a)+"</b></span>"}
var M=mem("paper"),D=M.d,qid=cards.map(function(c){return c.querySelector("ol.pick").dataset.q}),wrB=r.querySelector("[data-qz-wrong]"),anB=r.querySelector("[data-qz-anew]"),info=r.querySelector("[data-qz-info]"),lastP=r.querySelector("[data-qz-last]");D.n=r.getAttribute("aria-label");
function pack(){var s={},d=[];qid.forEach(function(q,i){if(sel[i]!=null)s[q]=sel[i];if(done[i])d.push(q)});return{s:s,d:d,c:cur,m:mode,o:L.map(function(c){return qid[c]})}}
function keep(){if(ex){D.e=pack();D.e.x=left}else{var p=pack();D.s=p.s;D.d=p.d;D.c=p.c;D.m=p.m;D.o=p.o}M.put()}
function score(){return D.l?D.l.n+" of "+D.l.of+" right last time":""}
function count2(o){return Object.keys(o.s||{}).length}
function note(){if(ex){lastP.hidden=true;return}var e=D.e,on=done.some(Boolean)&&!D.f;
lastP.innerHTML=e?"<span>Timed paper: "+count2(e)+" answered, "+fmt(e.x)+" left.</span><button type=button data-pd-cont>Continue</button><button type=button data-pd-drop>Drop it</button>":on?"<span>Carrying on where you left off.</span><button type=button data-qz-fresh>Start over</button>":D.l?score():"";lastP.hidden=!lastP.textContent}
function card(){var e=ex?{s:pack().s,x:left}:D.e,n=done.filter(Boolean).length,go=e||n&&!D.f;openB.textContent=e?"Continue the timed paper":go?"Continue":"Start";anB.hidden=!go;anB.textContent=e&&!ex?"Drop the timed paper":"Start over";info.textContent=e?count2(e)+" of "+cards.length+" answered \u00b7 "+fmt(e.x)+" left":go?n+" of "+cards.length+" answered":score()||cards.length+" questions \u00b7 answers explained"}
/* A timed paper stands still while its page is closed: the answers and the time left are on this device. */
function run(){clearInterval(tick);clock.hidden=false;clock.textContent=fmt(left);tick=setInterval(function(){left--;clock.textContent=fmt(Math.max(left,0));if(left%5===0)keep();if(left<=0)end()},1000)}
function resume(){var e=D.e;if(!e)return;clear();ex=1;mode="";tabs.forEach(function(t){t.setAttribute("aria-selected","false")});L=cards.map(function(c,k){return k});qid.forEach(function(q,i){if(e.s[q]==null)return;sel[i]=e.s[q];var b=btns(i)[sel[i]];if(b)b.classList.add("on")});
ttl.textContent=base+", timed";of.textContent="of "+L.length+" right";r.classList.remove("over");r.classList.add("exam");fin.hidden=true;build();left=e.x;exB.hidden=true;run();show(Math.min(L.length-1,e.c||0));note()}
window.addEventListener("pagehide",function(){if(ex)keep()});
var openB=r.querySelector("[data-qz-open]"),exitB=r.querySelector("[data-qz-exit]"),pushed=0;
function full(o){r.classList.toggle("full",o);document.documentElement.classList.toggle("qz-full",o);if(o){r.scrollTop=0;if(!pushed){try{history.pushState({qz:1},"");pushed=1}catch(e){}}}else sheet(false)}
window.addEventListener("popstate",function(){if(r.classList.contains("full")){pushed=0;full(false);if(ex){keep();clearInterval(tick)}card()}});
function sheet(o){r.classList.toggle("sheet",o);document.body.classList.toggle("qz-open",o);if(o){var g=r.querySelector(".qz-nav [aria-current]");if(g)g.scrollIntoView({block:"nearest"})}}

function grid(o){if(!allB)return;r.classList.toggle("grid",o);allB.setAttribute("aria-expanded",o?"true":"false");allB.textContent=o?"Close":"All";if(!o&&go[cur])nav.scrollLeft+=go[cur].getBoundingClientRect().left-nav.getBoundingClientRect().left-nav.clientWidth/2+18}
function mix(a){for(var i=a.length-1;i>0;i--){var j=Math.floor(Math.random()*(i+1)),t=a[i];a[i]=a[j];a[j]=t}return a}
function btns(c){return [].slice.call(cards[c].querySelectorAll("ol.pick button"))}
function mark(i){var c=L[i];go[i].className=done[c]?(ok[c]?"right":"wrong"):(ex&&sel[c]!=null?"ans":"")}
function build(){nav.innerHTML="";go=L.map(function(c,i){var li=document.createElement("li"),b=document.createElement("button");b.type="button";b.dataset.qzGo=i;b.setAttribute("aria-label","Question "+(i+1));b.textContent=i+1;li.appendChild(b);nav.appendChild(li);return b});L.forEach(function(c,i){mark(i)})}
function set(m,order,at){mode=m;rev=null;tabs.forEach(function(t){t.setAttribute("aria-selected",t.dataset.pdTab===m?"true":"false")});
L=cards.map(function(c,k){return k}).filter(function(k){return !m||subs[k]===m});if(order&&order.length===L.length)L=order;else if(!m&&tabs.length>1)mix(L);
ttl.textContent=m?m+" \\u00b7 "+base:tabs.length>1?base+", mixed":base;of.textContent="of "+L.length+" right";r.classList.remove("over");fin.hidden=true;build();show(at||0)}
function show(i){cur=i;var c=L[i];cards.forEach(function(x,k){x.classList.toggle("on",k===c)});go.forEach(function(g,k){if(k===i)g.setAttribute("aria-current","step");else g.removeAttribute("aria-current")});
count.textContent="Question "+(i+1)+" of "+L.length;bar.style.width=(i+1)/L.length*100+"%";prev.disabled=i===0;if(nav.scrollWidth>nav.clientWidth)nav.scrollLeft+=go[i].getBoundingClientRect().left-nav.getBoundingClientRect().left-nav.clientWidth/2+18;
if(ex){main.disabled=false;main.textContent=i<L.length-1?"Next question":"Finish the paper";hint.textContent=sel[c]!=null?"Answer saved.":"Pick an answer, or move on."}
else if(done[c]){main.disabled=false;main.textContent=i<L.length-1?"Next question":"See your score";hint.textContent=ok[c]?"Right.":"Not quite. Read why below."}
else{main.textContent="Check answer";main.disabled=sel[c]==null;hint.textContent="Pick an answer, then check it."}
subW.hidden=!!(ex||done[c]);sub.disabled=sel[c]==null;if(ph.matches&&!ex&&!done[c]){main.disabled=false;main.textContent=i<L.length-1?"Next":"See your score"}if(ph.matches){if(main.textContent==="Next question")main.textContent="Next";else if(main.textContent==="Finish the paper")main.textContent="Finish"}if(rev)main.textContent=rev.indexOf(i)<rev.length-1?(ph.matches?"Next":"Next wrong answer"):"Back to your score"}
function pick(c,k){if(done[c])return;sel[c]=k;btns(c).forEach(function(b,j){b.classList.toggle("on",j===k)});if(ex)mark(cur);show(cur);keep()}
function grade(c){var a=+cards[c].querySelector("ol.pick").dataset.a,bs=btns(c);done[c]=1;ok[c]=sel[c]===a;
bs.forEach(function(b,j){b.classList.remove("on");if(j===a)b.classList.add("right");else if(j===sel[c])b.classList.add("wrong");b.disabled=true});
cards[c].classList.add("checked");verdict(cards[c],a,sel[c]);var d=cards[c].querySelector("details");if(d)d.open=true}
function check(c){grade(c);mark(cur);show(cur);D.f=0;M.work(qid[c],sel[c]);keep()}
function finish(){lastP.hidden=true;var n=L.filter(function(c){return ok[c]}).length,N=L.length,bad=L.filter(function(c){return done[c]&&!ok[c]}).length;rev=null;wrB.hidden=!bad;wrB.textContent=bad===1?"See your wrong answer":"See your "+bad+" wrong answers";if(L.some(function(c){return done[c]})){D.l={n:n,of:N};if(!mode)D.f=1;M.put()}count.textContent="Your score";bar.style.width="100%";grid(false);go.forEach(function(g){g.removeAttribute("aria-current")});r.classList.add("over");fin.hidden=false;r.querySelector("[data-qz-score]").textContent=n;
r.querySelector("[data-qz-line]").textContent=n===N?"Every one right. The full bank has many more like these.":n>=N/2?"A good start. Keep practicing to lock it in.":"Read the explanations again, then keep practicing."}
function fmt(t){var h=Math.floor(t/3600),m=Math.floor(t%3600/60),x=t%60;return (h?h+":"+(m<10?"0":""):"")+m+":"+(x<10?"0":"")+x}
function stop(){clearInterval(tick);tick=0;clock.hidden=true;if(exB)exB.hidden=false;r.classList.remove("exam")}
function end(){if(!ex)return;ex=0;stop();D.e=undefined;D.s={};D.d=[];L.forEach(function(c){if(sel[c]!=null)M.work(qid[c],sel[c])});L.forEach(function(c){if(!done[c])grade(c)});L.forEach(function(c,i){mark(i)});finish();top()}
function clear(){cards.forEach(function(x,c){sel[c]=ok[c]=done[c]=undefined;x.classList.remove("checked");var v0=x.querySelector(".qz-verdict");if(v0)v0.remove();var d=x.querySelector("details");if(d)d.open=false;btns(c).forEach(function(b){b.className="";b.disabled=false})})}
function startExam(){clear();ex=1;mode="";tabs.forEach(function(t){t.setAttribute("aria-selected","false")});L=cards.map(function(c,k){return k});
ttl.textContent=base+", timed";of.textContent="of "+L.length+" right";r.classList.remove("over");r.classList.add("exam");fin.hidden=true;build();show(0);
left=+exB.dataset.pdExam*60;exB.hidden=true;D.s={};D.d=[];run();keep();note();top()}
function top(){if(r.classList.contains("full")){r.scrollTop=0;return}if(r.getBoundingClientRect().top<70)r.scrollIntoView({block:"start"})}
function reset(){if(ex){ex=0;stop()}D.e=undefined;D.f=0;D.s={};D.d=[];cards.forEach(function(x,c){sel[c]=ok[c]=done[c]=undefined;cards[c].classList.remove("checked");var v1=cards[c].querySelector(".qz-verdict");if(v1)v1.remove();var d=cards[c].querySelector("details");if(d)d.open=false;btns(c).forEach(function(b){b.className="";b.disabled=false})});set(mode);keep();note()}
r.addEventListener("click",function(e){var t=e.target.closest("button");if(!t||!r.contains(t))return;
if(allB&&t===allB){grid(!r.classList.contains("grid"));return}
if(t===exB){startExam();return}
if(t.hasAttribute("data-pd-cont")){resume();return}
if(t.hasAttribute("data-pd-drop")||t===anB&&D.e&&!ex){D.e=undefined;M.put();note();card();return}
if(t===anB||t.hasAttribute("data-qz-fresh")){reset();card();return}
if(t===wrB){rev=[];L.forEach(function(c,i){if(done[c]&&!ok[c])rev.push(i)});r.classList.remove("over");fin.hidden=true;show(rev[0]);top();return}
if(t===prB){window.print();return}
if(t.hasAttribute("data-pd-tab")&&ex)return;
if(t.hasAttribute("data-pd-tab")){if(t.dataset.pdTab!==mode||!mode){set(t.dataset.pdTab);keep()}return}
if(t.closest("ol.pick")){var c=cards.indexOf(t.closest(".pq"));pick(c,btns(c).indexOf(t));return}
if(t===openB){if(ex)run();else if(D.e)resume();full(true);return}
if(t===exitB){if(pushed)history.back();else full(false);return}
if(t.hasAttribute("data-qz-close")){sheet(false);return}
if(t===palB){grid(false);sheet(true);return}
if(t===sub){var c3=L[cur];if(sel[c3]!=null&&!done[c3])check(c3);return}
if(t.hasAttribute("data-qz-go")){rev=null;r.classList.remove("over");fin.hidden=true;var w=r.classList.contains("grid")||r.classList.contains("sheet");sheet(false);show(+t.dataset.qzGo);if(w){grid(false);top()}return}
if(t===prev){var b0=rev?rev[rev.indexOf(cur)-1]:cur-1;if(b0>=0)show(b0);return}
if(t===main&&rev){var n0=rev[rev.indexOf(cur)+1];if(n0==null)finish();else show(n0);top();return}
if(t===main&&ex){if(cur<L.length-1){show(cur+1);top()}else end();return}
if(t===main){var c2=L[cur];if(!done[c2]&&(sel[c2]!=null||!ph.matches)){if(sel[c2]!=null)check(c2)}else if(cur<L.length-1){show(cur+1);top()}else{finish();top()}return}
if(t.hasAttribute("data-qz-again"))reset()});
r.addEventListener("keydown",function(e){if(e.target.closest("input,textarea,summary,[role=tab]"))return;var k=e.key.toUpperCase(),m="ABCD".indexOf(k),c=L[cur];if(m<0&&/^[1-4]$/.test(k))m=+k-1;
if(m>=0&&m<btns(c).length&&!r.classList.contains("over")){pick(c,m);e.preventDefault()}else if(e.key==="Enter"&&e.target.tagName!=="A"&&!e.target.closest("ol.pick")&&e.target!==main){main.click();e.preventDefault()}});
if(ph.addEventListener)ph.addEventListener("change",function(){if(!ph.matches&&r.classList.contains("full")){if(pushed)history.back();else full(false)}sheet(false);if(!r.classList.contains("over"))show(cur)});
document.addEventListener("keydown",function(e){if(e.key==="Escape"&&r.classList.contains("sheet"))sheet(false)});
/* Carry on from where this device left off. A timed paper waits for the visitor to press Continue. */
var S=D.s||{},G=D.d||[],O=(D.o||[]).map(function(q){return qid.indexOf(q)});if(G.length&&!D.f){qid.forEach(function(q,i){if(S[q]==null)return;sel[i]=S[q];if(G.indexOf(q)>=0)grade(i);else{var b=btns(i)[sel[i]];if(b)b.classList.add("on")}});
var m0=tabs.some(function(t){return t.dataset.pdTab===(D.m||"")})?D.m||"":"";set(m0,O.indexOf(-1)<0?O:null,Math.min(O.length-1,D.c||0))}else set("");
note();card()})()`;
