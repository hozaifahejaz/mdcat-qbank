/* Small line icons for experiment 12, drawn on a 24 grid: one stroke weight, round ends, currentColor. Original
   artwork, decorative only. */

const paths: Record<string, string> = {
  check: "M5 12.5l4.5 4.5L19 7.5",
  flask: "M9 3h6M10 3v6l-5 9a2 2 0 0 0 1.8 3h10.4A2 2 0 0 0 19 18l-5-9V3M7.5 14h9",
  atom: "M12 12m-1.6 0a1.6 1.6 0 1 0 3.2 0a1.6 1.6 0 1 0-3.2 0M12 3c-2.5 0-4 4-4 9s1.5 9 4 9 4-4 4-9-1.5-9-4-9zM4.2 7.5c-1.2 2.2 1.6 5.6 6.1 8.2s8.8 3.2 10-1M19.8 7.5c-1.2-2.2-5.5-1.6-10 1s-7.3 6-6.1 8.2",
  heart: "M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10zM7 12h2.5l1.5-2.5 2 5 1.5-2.5H17",
  timer: "M12 13m-7 0a7 7 0 1 0 14 0a7 7 0 1 0-14 0M12 13V9.5M10 3h4M18.5 6.5l1.2-1.2",
  book: "M5 4.5A1.5 1.5 0 0 1 6.5 3H19v15H6.5A1.5 1.5 0 0 0 5 19.5zM5 19.5A1.5 1.5 0 0 0 6.5 21H19M9 7h6",
  stethoscope: "M6 3v6a4 4 0 0 0 8 0V3M10 13v2a5 5 0 0 0 10 0v-2M20 11m-2 0a2 2 0 1 0 4 0a2 2 0 1 0-4 0",
  pill: "M9.5 4.5a5 5 0 0 1 7 7l-5 5a5 5 0 0 1-7-7zM7 9.5l7 7",
  dna: "M7 3c0 6 10 6 10 12s-10 3-10 6M17 3c0 6-10 6-10 12s10 3 10 6M8.5 6h7M8.5 18h7M10 9.5h4",
  microscope: "M9 4l4 2-4 8-4-2zM11 5l1.5-3M7 13l-1 2M6 21h12M14 21a5 5 0 0 0-1-9.5M9 18h6",
  flag: "M6 21V4M6 4h10l-2 4 2 4H6",
  retry: "M4 12a8 8 0 1 0 2.5-5.8M4 4v4.5h4.5",
  bolt: "M13 3L5 13.5h6L10 21l8-10.5h-6z",
  pager: "M4 7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2zM7 8h10v4H7zM8 15.5h2M14 15.5h2",
  layers: "M12 3l9 5-9 5-9-5zM3 13l9 5 9-5",
  arrow: "M5 12h14M13 6l6 6-6 6",
  bed: "M3 18V7M3 14h18v4M21 14v-2a3 3 0 0 0-3-3h-7v5M7 11m-1.5 0a1.5 1.5 0 1 0 3 0a1.5 1.5 0 1 0-3 0",
  device: "M3 5h13v10H3zM1 18h17M18 9h4v11h-4z",
};

export default function Glyph({ name, size = 20, stroke = 1.8 }: { name: keyof typeof paths | string; size?: number; stroke?: number }) {
  return (
    <svg width={size} height={size} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={stroke} strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
      <path d={paths[name] ?? ""} />
    </svg>
  );
}
