/* What is wrong with a "marks obtained out of total" pair, said beside the box it is about; empty when nothing is, or
   when the box is still blank. `what` names the marks: "MDCAT", "Your FSc". */
export function markProblem(got: string, of: string | number, what: string): string {
  const total = typeof of === "number" ? of : parseFloat(of);
  if (!got.trim()) return "";
  if (!/^\s*\d*\.?\d+\s*$|^\s*\d+\.\s*$/.test(got)) return "Enter a number.";
  if (!Number.isFinite(total) || total <= 0) return "Enter the total marks too.";
  return parseFloat(got) > total ? `${what} is out of ${total.toLocaleString("en-GB")}.` : "";
}
