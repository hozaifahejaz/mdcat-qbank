/* Line drawings for the tool pages (MDCAT 2027, mock test, past papers, calculators), in the same style as the home
   page's hero objects (components/experiment8/HeroIcons.tsx): a 160 grid, one stroke weight, round ends and a soft
   fill at 0.18 opacity, all in currentColor. Original artwork, decorative only. */
const circ = (cx: number, cy: number, r: number) => `M${cx - r} ${cy}a${r} ${r} 0 1 0 ${r * 2} 0a${r} ${r} 0 1 0 ${-r * 2} 0`;

type Shape = { soft?: string; line: string; dash?: string };

const shapes: Record<string, Shape> = {
  calendar: {
    soft: "M24 58h112v74q0 10-10 10H34q-10 0-10-10z",
    line: "M34 30h92q10 0 10 10v92q0 10-10 10H34q-10 0-10-10V40q0-10 10-10zM24 58h112M52 18v24M108 18v24M46 80h14M73 80h14M100 80h14M46 104h14M73 104h14M100 104h14M46 126h14M73 126h14",
    dash: `${circ(107, 105, 17)}`,
  },
  stopwatch: {
    soft: `${circ(80, 90, 50)}`,
    line: `${circ(80, 90, 50)}M68 18h24M80 18v22M80 90V62M80 90l20 14M122 46l10-10M128 30l10 10`,
    dash: `${circ(80, 90, 38)}`,
  },
  papers: {
    soft: "M44 30h66l22 22v88q0 8-8 8H44q-8 0-8-8V38q0-8 8-8z",
    line: "M44 30h66l22 22v88q0 8-8 8H44q-8 0-8-8V38q0-8 8-8zM110 30v22h22M52 70h44M52 88h60M52 106h60M52 124h36M28 50v94q0 10 10 10h76",
  },
  calculator: {
    soft: "M42 22h76q10 0 10 10v28H32V32q0-10 10-10z",
    line: "M42 22h76q10 0 10 10v106q0 10-10 10H42q-10 0-10-10V32q0-10 10-10zM32 60h96M50 40h44M52 80h10M75 80h10M98 80h10M52 102h10M75 102h10M98 102v24M52 124h10M75 124h10",
  },
  target: {
    soft: `${circ(74, 86, 54)}`,
    line: `${circ(74, 86, 54)}${circ(74, 86, 34)}${circ(74, 86, 13)}M74 86l60-60M118 26l16 0 0 16M134 26l-14 14`,
  },
  pencil: {
    soft: "M38 122l70-70 18 18-70 70-22 4z",
    line: "M38 122l70-70 18 18-70 70-24 6zM98 62l18 18M108 52l10-10q6-6 12 0l6 6q6 6 0 12l-10 10M38 122l18 18",
    dash: "M24 150h112",
  },
  stethoscope: {
    soft: `${circ(122, 70, 20)}`,
    line: `M44 22c-8 30-4 56 30 64M104 22c8 30 4 56-30 64M40 14l6 10M108 14l-6 10M74 86v10c0 30 24 44 40 30 8-7 8-18 8-36${circ(122, 70, 20)}${circ(122, 70, 9)}${circ(74, 86, 4)}`,
  },
  flask: {
    soft: "M46 98q8.5-6 17 0t17 0 17 0 17 0l18 30q6 14-8 14H36q-14 0-8-14z",
    line: `M58 14h44M66 14v8M94 14v8M68 22v40l-40 66q-6 14 8 14h88q14 0 8-14L92 62V22M66 34h28M46 98q8.5-6 17 0t17 0 17 0 17 0M100 74h-6M106 86h-6${circ(66, 120, 6)}${circ(92, 126, 4)}${circ(80, 112, 3)}`,
  },
};

export type DrawnName = keyof typeof shapes;

export function Drawn({ name, className }: { name: DrawnName; className?: string }) {
  const o = shapes[name]!;
  const sp = { fill: "none", stroke: "currentColor", strokeWidth: 6, strokeLinecap: "round", strokeLinejoin: "round" } as const;
  return (
    <svg className={className} viewBox="0 0 160 160" aria-hidden="true">
      {o.soft && <path d={o.soft} fill="currentColor" opacity=".18" />}
      <path d={o.line} {...sp} />
      {o.dash && <path d={o.dash} {...sp} strokeDasharray="1 12" />}
    </svg>
  );
}

/* The top of a tool page, in the home page's manner: centred, a short line above, a two-part headline with the second
   part in the pre-medical green, one sentence under it, the actions, and a drawing on each side. */
export function ToolHero({ kicker, title, accent, sub, children, left, right }: {
  kicker: string; title: string; accent: string; sub: React.ReactNode; children?: React.ReactNode; left: DrawnName; right: DrawnName;
}) {
  return (
    <header className="tl-hero">
      <Drawn name={left} className="tl-obj tl-left" />
      <Drawn name={right} className="tl-obj tl-right" />
      <p className="tl-kicker">{kicker}</p>
      <h1>{title}<span>{accent}</span></h1>
      <p className="tl-sub">{sub}</p>
      {children && <div className="tl-acts">{children}</div>}
    </header>
  );
}

/* A centred section heading in plain words, as on the home page. */
export function ToolHead({ title, sub }: { title: string; sub?: string }) {
  return (
    <div className="tl-head">
      <h2>{title}</h2>
      {sub && <p>{sub}</p>}
    </div>
  );
}
