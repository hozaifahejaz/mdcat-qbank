import type { ReactNode } from "react";
import { Figure } from "@/components/test/Figure";
import { rich } from "@/lib/rich";

/* Long explanations (the doctor questions, UWorld style). An explanation with no line break is shown as before, one
   paragraph. One with line breaks is read as blocks, each separated by a blank line or by its own start:

     ## Heading                    a small heading
     - item / 1. item              a list
     | A | B |  then  |---|---|    a table (the first row is its header)
     > text                        a "Key point" box
     ```flow                       a flowchart, one step per line, top to bottom:
     Step text                       a box
     ? Question | Yes: x | No: y     a decision with its branches side by side
     ```
     ```svg ... ```                a drawing, shown as an image like a question figure (nothing in it can run)

   Inside any block: **bold**, and _{sub} ^{sup} as everywhere else. Written for staff, so it is forgiving: anything it
   doesn't recognise is a paragraph. */

export const isBlocks = (s: string | null | undefined) => !!s && s.includes("\n");

let key = 0;
function italics(s: string): ReactNode[] {
  // *Species names* in italics; a lone star (a footnote, "p < 0.05*") stays as typed.
  return s.split(/(\*[^*\s](?:[^*]*[^*\s])?\*)/).map((part) =>
    part.length > 2 && part.startsWith("*") && part.endsWith("*") ? <i key={key++}>{rich(part.slice(1, -1))}</i> : part ? <span key={key++}>{rich(part)}</span> : null);
}
function inline(s: string): ReactNode[] {
  const out: ReactNode[] = [];
  s.replace(/ (?:->|=>) /g, " \u2192 ").split(/(\*\*[^*]+\*\*)/).forEach((part) => {
    if (part.startsWith("**") && part.endsWith("**") && part.length > 4) out.push(<b key={key++}>{italics(part.slice(2, -2))}</b>);
    else if (part) out.push(...italics(part));
  });
  return out;
}
const plainText = (s: string) => s.replace(/\*\*?/g, "").replace(/[_^]\{([^}]*)\}/g, "$1");

const cells = (row: string) => {
  const c = row.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((x) => x.trim());
  while (c.length > 1 && /^-?$/.test(c[c.length - 1]!)) c.pop(); // empty (or "-") cells at the end are not columns
  return c;
};

/* Flowcharts. The intended syntax is one step per line and `? Question | Yes: x | No: y` for a decision, but many were
   typed as text drawings: steps starting "->", indented branches, numbered steps, bullets, a sentence wrapped over two
   lines. Those are read as what they mean: a typed arrow is dropped (the chart draws its own), a wrapped line joins
   its step, and an indented line hangs under the step above it as a branch instead of becoming the next step. A
   drawing made of rules and pipes (a timeline) is shown as typed, in a fixed-width box. */
type Step = { text: string; mark: "" | "to" | "dot" | "num"; num: string; indent: number; kids: Step[] };
const MARK = /^(->|=>|→|⇒|↓|[-•*](?=\s)|\d{1,2}[.)](?=\s))\s*/;
const opens = (t: string) => (t.match(/\(/g) ?? []).length > (t.match(/\)/g) ?? []).length;

function parseFlow(raw: string[]): Step[] {
  const flat: Step[] = [];
  for (const line of raw) {
    if (!line.trim()) continue;
    const lead = line.replace(/\t/g, "  ").match(/^ */)![0].length;
    let t = line.trim();
    const m = t.match(MARK);
    let mark: Step["mark"] = "", num = "";
    if (m) {
      const k = m[1]!;
      mark = /^\d/.test(k) ? "num" : /^[-•*]$/.test(k) ? "dot" : "to";
      if (mark === "num") num = k.replace(/[.)]$/, "");
      t = t.slice(m[0].length);
    }
    const prev = flat[flat.length - 1];
    // A wrapped line: no mark of its own, and the line above stops mid-thought (a comma, an open bracket) or this one
    // goes on in lower case.
    if (prev && !mark && !t.startsWith("?") && lead > prev.indent && (/([,(;/+-]|->|→)$/.test(prev.text) || opens(prev.text) || (/^[a-z(]/.test(t) && !/:$/.test(prev.text)))) {
      prev.text += " " + t;
      continue;
    }
    flat.push({ text: t, mark, num, indent: lead <= 2 ? 0 : lead, kids: [] });
  }
  const top: Step[] = [];
  const stack: Step[] = [];
  for (const st of flat) {
    st.text = st.text.replace(/\s*(?:->|=>)\s*/g, " → ");
    while (stack.length && stack[stack.length - 1]!.indent >= st.indent) stack.pop();
    (stack.length ? stack[stack.length - 1]!.kids : top).push(st);
    stack.push(st);
  }
  return top;
}

function Ask({ line }: { line: string }) {
  const [q, ...ways] = line.slice(1).split("|").map((x) => x.trim());
  return (
    <li className="xf-ask">
      <span className="xf-q">{inline(q ?? "")}</span>
      <span className="xf-ways">
        {ways.map((w) => {
          const at = w.indexOf(":");
          return <span key={key++} className="xf-way">{at > 0 ? <><b>{w.slice(0, at)}</b>{inline(w.slice(at + 1).trim())}</> : inline(w)}</span>;
        })}
      </span>
    </li>
  );
}

function Branches({ steps }: { steps: Step[] }) {
  return (
    <ul className="xf-sub">
      {steps.map((s) => (
        <li key={key++} className={s.mark === "to" ? "xf-to" : s.mark === "num" ? "xf-num" : undefined}>
          {s.mark === "num" && <b className="xf-n">{s.num}</b>}
          {inline(s.text)}
          {s.kids.length > 0 && <Branches steps={s.kids} />}
        </li>
      ))}
    </ul>
  );
}

function Flow({ lines }: { lines: string[] }) {
  if (lines.some((l) => /\|_{2,}|_{4,}|-{4,}/.test(l))) {
    return <pre className="xf-pre" aria-label="Timeline">{lines.join("\n").replace(/^\n+|\s+$/g, "")}</pre>;
  }
  return (
    <ol className="xflow" aria-label="Flowchart">
      {parseFlow(lines).map((s) =>
        s.text.startsWith("?") && !s.kids.length ? <Ask key={key++} line={s.text} /> : (
          <li key={key++} className={"xf-step" + (s.mark === "num" ? " has-n" : "") + (/^[^a-z]*[A-Z]{3}[^a-z]*:?$/.test(s.text) && s.kids.length ? " xf-head" : "")}>
            {s.mark === "num" && <b className="xf-n">{s.num}</b>}
            <span>{inline(s.text)}</span>
            {s.kids.length > 0 && <Branches steps={s.kids} />}
          </li>
        ))}
    </ol>
  );
}

function Table({ rows }: { rows: string[] }) {
  const body = rows.filter((r) => !/^\s*\|?\s*:?-{2,}/.test(r));
  let [head = [], ...rest] = body.map(cells);
  // One row under a wide header (letters over names, a mnemonic) reads better turned on its side.
  if (rest.length === 1 && head.length >= 4 && rest[0]!.length === head.length) {
    rest = head.map((h, j) => [h, rest[0]![j]!]);
    head = ["", ""];
  }
  const width = Math.max(head.length, ...rest.map((r) => r.length));
  // One column is a list with a heading, not a table.
  if (width === 1) {
    return (
      <div className="xblocks">
        {head[0] && <h3 className="xh">{inline(head[0])}</h3>}
        <ul className="xlist">{rest.map((r) => <li key={key++}>{inline(r[0] ?? "")}</li>)}</ul>
      </div>
    );
  }
  // Five or more columns become stacked cards on a phone (CSS), each value under its column's name.
  const wide = width >= 5;
  return (
    <div className={"xtable" + (wide ? " xwide" : "")}>
      <table>
        {head.some(Boolean) && <thead><tr>{head.map((c) => <th key={key++}>{inline(c)}</th>)}</tr></thead>}
        <tbody>
          {rest.map((r) =>
            // A row of one cell in a wider table is a note typed into the table: it spans the full width.
            r.length === 1 ? <tr key={key++} className="xnote"><td colSpan={width}>{inline(r[0]!)}</td></tr> : (
              <tr key={key++}>{r.map((c, j) => <td key={key++} data-th={wide ? plainText(head[j] ?? "") : undefined}>{inline(c)}</td>)}</tr>
            ))}
        </tbody>
      </table>
    </div>
  );
}

export function Blocks({ text }: { text: string }) {
  const lines = text.replace(/\r/g, "").split("\n");
  const out: ReactNode[] = [];
  let i = 0;
  while (i < lines.length) {
    const line = lines[i]!;
    const t = line.trim();
    if (!t) { i++; continue; }
    if (t.startsWith("```")) {
      const kind = t.slice(3).trim();
      const body: string[] = [];
      i++;
      while (i < lines.length && !lines[i]!.trim().startsWith("```")) body.push(lines[i++]!);
      i++;
      if (kind === "svg") out.push(<Figure key={key++} svg={body.join("\n")} label="Diagram" />);
      else out.push(<Flow key={key++} lines={body} />);
      continue;
    }
    if (t.startsWith("## ") || t.startsWith("### ")) { out.push(<h3 key={key++} className="xh">{inline(t.replace(/^#+\s*/, ""))}</h3>); i++; continue; }
    if (t.startsWith(">")) {
      const body: string[] = [];
      while (i < lines.length && lines[i]!.trim().startsWith(">")) body.push(lines[i++]!.trim().replace(/^>\s?/, ""));
      out.push(<aside key={key++} className="xkey"><span className="xkey-label">Key point</span><p>{inline(body.join(" ").replace(/^\**\s*key point\s*\**\s*[:.\u2013\u2014-]\s*\**\s*/i, "").replace(/^[a-z]/, (c) => c.toUpperCase()))}</p></aside>);
      continue;
    }
    if (t.startsWith("|")) {
      const rows: string[] = [];
      while (i < lines.length && lines[i]!.trim().startsWith("|")) rows.push(lines[i++]!);
      out.push(<Table key={key++} rows={rows} />);
      continue;
    }
    if (/^(-|\*|\d+\.)\s/.test(t)) {
      const ordered = /^\d+\./.test(t);
      const items: string[] = [];
      while (i < lines.length && /^(-|\*|\d+\.)\s/.test(lines[i]!.trim())) items.push(lines[i++]!.trim().replace(/^(-|\*|\d+\.)\s+/, ""));
      const kids = items.map((x) => <li key={key++}>{inline(x)}</li>);
      out.push(ordered ? <ol key={key++} className="xlist">{kids}</ol> : <ul key={key++} className="xlist">{kids}</ul>);
      continue;
    }
    const para: string[] = [];
    while (i < lines.length && lines[i]!.trim() && !/^(```|#{2,3} |>|\||-\s|\*\s|\d+\.\s)/.test(lines[i]!.trim())) para.push(lines[i++]!.trim());
    out.push(<p key={key++}>{inline(para.join(" "))}</p>);
  }
  return <div className="xblocks">{out}</div>;
}

/* A stem may hold a small data table, written as | rows like an explanation's. Everything around the table keeps its
   own line breaks (stems are shown with white-space: pre-line), so only the table rows are turned into a table. */
export const stemHasTable = (s: string | null | undefined) => !!s && /(^|\n)\s*\|/.test(s);

export function StemText({ text }: { text: string }) {
  if (!stemHasTable(text)) {
    // A reading passage: everything before the last line is the passage, set apart, and the last line is the question.
    const cut = text.trimEnd().lastIndexOf("\n");
    if (text.length > 400 && cut > 300) {
      return <><span className="passage">{rich(text.slice(0, cut).trim())}</span>{" "}<span>{rich(text.slice(cut + 1).trim())}</span></>;
    }
    return <>{rich(text)}</>;
  }
  const parts: ReactNode[] = [];
  const lines = text.replace(/\r/g, "").split("\n");
  let i = 0;
  while (i < lines.length) {
    if (lines[i]!.trim().startsWith("|")) {
      const rows: string[] = [];
      while (i < lines.length && lines[i]!.trim().startsWith("|")) rows.push(lines[i++]!);
      parts.push(<span key={key++} className="stem-table"><Blocks text={rows.join("\n")} /></span>);
    } else {
      const run: string[] = [];
      while (i < lines.length && !lines[i]!.trim().startsWith("|")) run.push(lines[i++]!);
      const t = run.join("\n").replace(/^\n+|\n+$/g, "");
      if (t) parts.push(<span key={key++}>{rich(t)}</span>);
    }
  }
  return <>{parts}</>;
}
