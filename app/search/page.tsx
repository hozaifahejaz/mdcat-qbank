import Shell from "@/components/public/Shell";
import { pageMeta } from "@/lib/public-meta";
import "../landing-new.css";
import "../public.css";

export const metadata = pageMeta({
  title: "Search the free pages",
  description: "Find a chapter, past paper, guide, calculator or medical college on the free pages.",
  path: "/search",
  index: false,
});

/* Finds a free page by what it is about. The list it looks through (/search.json) is written from the finished pages
   on every build (scripts/build-seo.mjs), so it is never out of step with the site. Everything happens in the browser. */
export default function Page() {
  return (
    <Shell trail={[{ name: "Home", href: "/" }, { name: "Search", href: "/search" }]} cta={false}>
      <header className="pub-head"><h1>Search</h1></header>
      <form className="srch" role="search" action="/search">
        <input name="q" type="search" aria-label="Search the free pages" placeholder="A chapter, paper, college or guide" autoComplete="off" autoCapitalize="off" spellCheck={false} />
        <p data-srch-note aria-live="polite">Chapters, past papers, guides, calculators and colleges.</p>
        <ol data-srch-list />
      </form>
      <script dangerouslySetInnerHTML={{ __html: SEARCH }} />
    </Shell>
  );
}

/* Every word typed must be in the page's title, address or description. Titles count most, and a word that begins
   one counts more than one inside it. Before matching, everyday short forms are spelled out (KE, bio, calc) and common
   misspellings put right (fisics, kemistry); a word found nowhere is swapped for the closest word the pages use, one
   or two letters away. When no page has every word, the pages with most of them are shown, and when none has any, a
   few popular pages. Arrow keys move from the box into the results and between them. */
const SEARCH = `(function(){var f=document.querySelector(".srch"),i=f.querySelector("input"),list=f.querySelector("[data-srch-list]"),note=f.querySelector("[data-srch-note]"),hint=note.textContent,all=null,vocab=null,wait=0;
var ALIAS={ke:"kinetic energy work",pe:"potential energy work",bio:"biology",chem:"chemistry",phy:"physics",phys:"physics",eng:"english",lr:"logical reasoning",calc:"calculator",calci:"calculator",agg:"aggregate",pp:"past paper",fisics:"physics",fizics:"physics",physic:"physics",physcis:"physics",fiziks:"physics",kemistry:"chemistry",chemestry:"chemistry",chemisty:"chemistry",kimya:"chemistry",bialogy:"biology",biolagy:"biology",englsh:"english",inglish:"english",merrit:"merit",mcat:"mdcat",mdact:"mdcat",mdcatt:"mdcat",pmdc:"mdcat",colleges:"college",fees:"fee"};
var POPULAR=[["/mdcat/past-papers","MDCAT past papers"],["/mdcat/aggregate-calculator","Aggregate calculator"],["/mdcat/mock-test","Free MDCAT mock test"],["/mdcat/syllabus","MDCAT syllabus"],["/mdcat/biology","Biology MCQs"],["/medical-colleges","Medical colleges"],["/nums-mdcat","NUMS MDCAT"]];
function norm(s){return s.toLowerCase().replace(/[^a-z0-9%]+/g," ").trim()}
function load(){if(all)return Promise.resolve();return fetch("/search.json").then(function(r){if(!r.ok)throw 0;return r.json()}).then(function(x){var v={};all=x.map(function(p){var t=norm(p[1]);t.split(" ").concat(norm(p[0]).split(" ")).forEach(function(w){if(w.length>3)v[w]=1});return{u:p[0],t:p[1],d:p[2],nt:" "+t+" ",nu:" "+norm(p[0])+" ",nd:" "+norm(p[2])+" "}});vocab=Object.keys(v)})}
function dist(a,b){if(Math.abs(a.length-b.length)>2)return 9;var p=[],k,j;for(j=0;j<=b.length;j++)p[j]=j;for(k=1;k<=a.length;k++){var c=[k];for(j=1;j<=b.length;j++)c[j]=Math.min(p[j]+1,c[j-1]+1,p[j-1]+(a[k-1]===b[j-1]?0:1));p=c}return p[b.length]}
function score(p,x){return p.nt.indexOf(" "+x+" ")>=0?12:p.nt.indexOf(" "+x)>=0?9:p.nu.indexOf(" "+x)>=0?6:p.nd.indexOf(" "+x)>=0?2:0}
function best(p,x){var n=score(p,x);if(!n&&x.length>3&&x.charAt(x.length-1)==="s")n=score(p,x.slice(0,-1));return n}
function fix(x){if(x.length<4||all.some(function(p){return best(p,x)>0}))return x;var lim=x.length<6?1:2,top=null,d=9;vocab.forEach(function(v){var e=dist(x,v);if(e<d||(e===d&&top&&v.length<top.length)){d=e;top=v}});return top&&d<=lim?top:x}
function words(q){return norm(q.split(" ").map(function(w){return ALIAS[w]||w}).join(" ")).split(" ").map(fix)}
function show(hits){list.textContent="";hits.forEach(function(h){var li=document.createElement("li"),a=document.createElement("a"),b=document.createElement("b"),s=document.createElement("span");a.href=h.u;b.textContent=h.t;if(h.d){s.textContent=h.d}a.appendChild(b);if(h.d)a.appendChild(s);li.appendChild(a);list.appendChild(li)})}
function run(){var q=norm(i.value);history.replaceState(null,"",q?"?q="+encodeURIComponent(i.value.trim()):location.pathname);if(q.length<2){list.textContent="";note.textContent=hint;return}
load().then(function(){if(norm(i.value)!==q)return;var w=words(q),line=" "+w.join(" "),hits=[],some=[];all.forEach(function(p){var n=0,m=0;for(var k=0;k<w.length;k++){var s=best(p,w[k]);if(s){n+=s;m++}}if(!m)return;if(p.nt.indexOf(line)>=0)n+=8;var r=[n-p.u.split("/").length*.5-p.t.length/200,p];if(m===w.length)hits.push(r);else if(m*2>=w.length)some.push([r[0]+m*20,p])});
var near=!hits.length&&some.length;if(near)hits=some;hits.sort(function(a,b){return b[0]-a[0]});
if(!hits.length){show(POPULAR.map(function(x){return{u:x[0],t:x[1]}}));note.textContent="Nothing matched. Try one word, a chapter or a city, or start from a popular page:";return}
show(hits.slice(0,20).map(function(h){return h[1]}));note.textContent=(near&&q.split(" ").length>1?"No page has every word. The closest: ":"")+(hits.length>20?"the 20 closest of "+hits.length+" pages":hits.length+(hits.length===1?" page":" pages"))},function(){note.textContent="Search couldn't load. Check your connection and try again."})}
i.addEventListener("input",function(){clearTimeout(wait);wait=setTimeout(run,120)});f.addEventListener("submit",function(e){e.preventDefault();run()});
f.addEventListener("keydown",function(e){if(e.key!=="ArrowDown"&&e.key!=="ArrowUp")return;var links=[].slice.call(list.querySelectorAll("a")),at=links.indexOf(document.activeElement);if(!links.length)return;e.preventDefault();if(e.key==="ArrowDown")(links[at+1]||links[at]).focus();else if(at<=0)i.focus();else links[at-1].focus()});
var q0=new URLSearchParams(location.search).get("q");if(q0){i.value=q0;run()}else if(matchMedia("(pointer: fine)").matches)i.focus()})()`;
