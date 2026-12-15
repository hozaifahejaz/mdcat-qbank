/* How the 2026 FSc exams and results went at BISE Lahore, for the FSc date sheet and result pages.
   Sources: Lahore board date sheet (Ilm Ki Dunya, 6 May 2026): Part II from 20 May, Part I from 15 June, practicals
   10 to 31 July (Physics 10-14, Chemistry 15-19, Biology 20-24, Computer Science 27-31 July). Part II result
   23 September 2026, 10 AM, SMS 800291 (ProPakistani, 23 September 2026) and its gazette figures (ProPakistani,
   23 September 2026). Part I exams 15 June to 8 July, result 22 October 2026 and its gazette figures (TechJuice,
   October 2026). Reforms: Part I results to move to the second week of August from 2027, step marking and an item
   bank (ProPakistani, 20 August 2026). The nine Punjab boards plan e-sheets for four science subjects in 2027
   (Ilm Ki Dunya, 11 November 2026). */
export const lahore2026 = {
  part2Start: "20 May 2026",
  part1: "15 June to 8 July 2026",
  practicals: [["Physics", "10 to 14 July"], ["Chemistry", "15 to 19 July"], ["Biology", "20 to 24 July"], ["Computer Science", "27 to 31 July"]] as [string, string][],
  part2Result: "23 September 2026",
  part1Result: "22 October 2026",
  sms: "800291",
  part2: { appeared: 189373, passed: 123060, pct: 64.98, premed: { appeared: 39477, passed: 32878, pct: 83.28 } },
  part1Stats: { appeared: 165245, passed: 99191, pct: 60.03, premed: { appeared: 31456, passed: 23327, pct: 74.16 } },
};
