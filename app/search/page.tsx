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
   one counts more than one inside it. */
const SEARCH = `(function(){var f=document.querySelector(".srch"),i=f.querySelector("input"),list=f.querySelector("[data-srch-list]"),note=f.querySelector("[data-srch-note]"),hint=note.textContent,all=null,wait=0;
function norm(s){return s.toLowerCase().replace(/[^a-z0-9%]+/g," ").trim()}
function load(){if(all)return Promise.resolve();return fetch("/search.json").then(function(r){if(!r.ok)throw 0;return r.json()}).then(function(x){all=x.map(function(p){return{u:p[0],t:p[1],d:p[2],nt:" "+norm(p[1])+" ",nu:" "+norm(p[0])+" ",nd:" "+norm(p[2])+" "}})})}
function run(){var q=norm(i.value);history.replaceState(null,"",q?"?q="+encodeURIComponent(i.value.trim()):location.pathname);if(q.length<2){list.textContent="";note.textContent=hint;return}
load().then(function(){if(norm(i.value)!==q)return;var w=q.split(" "),hits=[];all.forEach(function(p){var n=0;for(var k=0;k<w.length;k++){var x=w[k],s=p.nt.indexOf(" "+x+" ")>=0?12:p.nt.indexOf(" "+x)>=0?9:p.nu.indexOf(" "+x)>=0?6:p.nd.indexOf(" "+x)>=0?2:0;if(!s)return;n+=s}if(p.nt.indexOf(" "+q)>=0)n+=8;hits.push([n-p.u.split("/").length*.5-p.t.length/200,p])});
hits.sort(function(a,b){return b[0]-a[0]});list.textContent="";hits.slice(0,20).forEach(function(h){var li=document.createElement("li"),a=document.createElement("a"),b=document.createElement("b"),s=document.createElement("span");a.href=h[1].u;b.textContent=h[1].t;s.textContent=h[1].d;a.appendChild(b);a.appendChild(s);li.appendChild(a);list.appendChild(li)});
note.textContent=!hits.length?"Nothing found. Try fewer words, or a chapter or city name.":hits.length>20?"The 20 closest of "+hits.length+" pages":hits.length+(hits.length===1?" page":" pages")},function(){note.textContent="Search couldn't load. Check your connection and try again."})}
i.addEventListener("input",function(){clearTimeout(wait);wait=setTimeout(run,120)});f.addEventListener("submit",function(e){e.preventDefault();run()});
var q0=new URLSearchParams(location.search).get("q");if(q0){i.value=q0;run()}else if(matchMedia("(pointer: fine)").matches)i.focus()})()`;
