import type { Metadata, Viewport } from "next";
import { Noto_Nastaliq_Urdu, Plus_Jakarta_Sans } from "next/font/google";
import Track from "@/components/Track";
import { shareImage } from "@/lib/share-image";
import { site } from "@/lib/site";
import "./globals.css";

const font = Plus_Jakarta_Sans({ subsets: ["latin"], weight: ["400", "500", "600", "700", "800"], variable: "--font-jakarta" });
const urdu = Noto_Nastaliq_Urdu({ subsets: ["arabic"], weight: ["400", "700"], variable: "--font-urdu", preload: false, display: "swap" });

const share = shareImage("/", `${site.name}: MDCAT, NUMS and AKU question bank`);

export const metadata: Metadata = {
  metadataBase: new URL(site.url),
  title: `${site.name} · MDCAT MCQs, NUMS and AKU Question Bank`,
  description: "Practice MCQs for MDCAT, NUMS and the AKU test by chapter, with a full explanation on every question, timed mocks and past papers. Start free.",
  icons: { icon: "/favicon.svg", apple: "/icons/apple-touch-icon.png" },
  manifest: "/manifest.webmanifest",
  openGraph: {
    type: "website",
    siteName: site.name,
    title: `${site.name} · MDCAT MCQs, NUMS and AKU Question Bank`,
    description: "Chapter-wise MDCAT practice, timed 180-question mocks and an explanation on every question.",
    url: "/",
    images: share.images,
  },
  twitter: share.twitter,
};

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  viewportFit: "cover",
  themeColor: "#fafafa",
};

/* Set the theme before first paint: a saved choice wins, otherwise follow the device. Also marks a browser that was
   let into the app before (lib/cache.ts keeps that), so its pages show their frame at once (app/auth.css). */
const themeScript = `(function(){try{var t=localStorage.getItem("theme");if(t!=="light"&&t!=="dark")t=matchMedia("(prefers-color-scheme: dark)").matches?"dark":"light";document.documentElement.setAttribute("data-theme",t);var c=t==="dark"?"#0c0d0f":"#fafafa",s=function(){var m=document.querySelector('meta[name="theme-color"]');if(m)m.setAttribute("content",c)};s();document.addEventListener("DOMContentLoaded",s)}catch(e){}try{if(JSON.parse(localStorage.getItem("seen:let-in")).v===true&&localStorage.getItem("seen:me"))document.documentElement.setAttribute("data-in","1")}catch(e){}})();`;

/* Browsers older than about March 2023 (Safari before 16.4, Chrome before 105) can't run the app: it needs :has(),
   @property and class static blocks. They get a plain notice at the top of the page instead of a blank screen. The
   two tests here arrived in the same releases as those features; nothing is loaded to patch them. */
const oldScript = `(function(){try{var C=window.CSS;if(C&&C.supports&&C.supports("selector(:has(a))")&&C.registerProperty)return}catch(e){}var b=document.getElementById("old-browser");if(b)b.hidden=false})();`;

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en" data-look="new" className={`${font.variable} ${urdu.variable}`} suppressHydrationWarning>
      <head>
        <script dangerouslySetInnerHTML={{ __html: themeScript }} />
      </head>
      <body>
        <div id="old-browser" hidden suppressHydrationWarning style={{ padding: "14px 16px", background: "#fff4d6", color: "#111214", font: "15px/1.5 Arial, Helvetica, sans-serif", borderBottom: "1px solid #e6c97a", textAlign: "center" }}>
          <b>This browser is too old for {site.name}.</b> Please update it (on an iPhone or iPad: Settings, General, Software Update), or open the site in an up-to-date Chrome, Safari, Firefox or Edge.
        </div>
        <script dangerouslySetInnerHTML={{ __html: oldScript }} />
        {children}
        <Track />
      </body>
    </html>
  );
}
