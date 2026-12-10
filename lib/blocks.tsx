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
function inline(s: string): ReactNode[] {
  const out: ReactNode[] = [];
  s.split(/(\*\*[^*]+\*\*)/).forEach((part) => {
    if (part.startsWith("**") && part.endsWith("**") && part.length > 4) out.push(<b key={key++}>{rich(part.slice(2, -2))}</b>);
    else if (part) out.push(<span key={key++}>{rich(part)}</span>);
  });
  return out;
}

const cells = (row: string) => row.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((c) => c.trim());

function Flow({ lines }: { lines: string[] }) {
  return (
    <ol className="xflow" aria-label="Flowchart">
      {lines.map((l) => {
        if (l.startsWith("?")) {
          const [q, ...ways] = l.slice(1).split("|").map((x) => x.trim());
          return (
            <li key={key++} className="xf-ask">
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
        return <li key={key++} className="xf-step">{inline(l)}</li>;
      })}
    </ol>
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
      else out.push(<Flow key={key++} lines={body.map((b) => b.trim()).filter(Boolean)} />);
      continue;
    }
    if (t.startsWith("## ") || t.startsWith("### ")) { out.push(<h3 key={key++} className="xh">{inline(t.replace(/^#+\s*/, ""))}</h3>); i++; continue; }
    if (t.startsWith(">")) {
      const body: string[] = [];
      while (i < lines.length && lines[i]!.trim().startsWith(">")) body.push(lines[i++]!.trim().replace(/^>\s?/, ""));
      out.push(<aside key={key++} className="xkey"><b>Key point</b><p>{inline(body.join(" "))}</p></aside>);
      continue;
    }
    if (t.startsWith("|")) {
      const rows: string[] = [];
      while (i < lines.length && lines[i]!.trim().startsWith("|")) rows.push(lines[i++]!);
      const body = rows.filter((r) => !/^\s*\|?\s*:?-{2,}/.test(r));
      const [head, ...rest] = body.map(cells);
      out.push(
        <div key={key++} className="xtable">
          <table>
            <thead><tr>{(head ?? []).map((c) => <th key={key++}>{inline(c)}</th>)}</tr></thead>
            <tbody>{rest.map((r) => <tr key={key++}>{r.map((c) => <td key={key++}>{inline(c)}</td>)}</tr>)}</tbody>
          </table>
        </div>,
      );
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
      return <><span className="passage">{rich(text.slice(0, cut).trim())}</span><span>{rich(text.slice(cut + 1).trim())}</span></>;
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
