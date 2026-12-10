# Search calendar for the public pages

Students search for the same things at the same points of every admission year. Each page has to be live and indexed a few months before its searches start, and pages with a year in the title have to move to the next year the day the test ends.

MDCAT 2027 has no date yet. There are reports that it will be held right after the FSc exams from 2027 (case B); PMDC has not confirmed this. Plan for case B, since it comes first.

| Case A (as 2026) | Case B (MDCAT after FSc) | Searches | Pages |
| --- | --- | --- | --- |
| Now to Jan | Now to Jan | medical colleges, top 10 colleges, MBBS fee, closing merit, FSc total marks | /guides/medical-colleges-in-pakistan, /guides/top-medical-colleges-in-pakistan, /guides/mbbs-fee-in-pakistan, /mdcat/merit-list, /fsc-pre-medical |
| Now to Mar | Now to Feb | mdcat 2027 date, new policy, syllabus 2027 | /mdcat/2027, /mdcat/syllabus |
| Jan to Apr | Dec to Feb | how to prepare for mdcat 2027, mdcat with FSc | /guides/how-to-prepare-for-mdcat, /guides/mdcat-and-fsc-together |
| May to Jul | Feb to Apr | mdcat 2027 registration, fee, NUMS registration | /guides/how-to-register-for-mdcat, /nums-mdcat |
| Jun to Sep | Mar to Jun | past papers, mock test, full length paper, most repeated MCQs | /mdcat/past-papers, /mdcat/mock-test, /mdcat/full-mock-test, chapter pages |
| Test day | Test day | mdcat 2027 paper, answer key | New past paper page (see below) |
| Result | Result | aggregate calculator, expected merit, passing marks | /mdcat/aggregate-calculator, /guides/mdcat-expected-merit-2027, /mdcat/marks-needed |
| Merit lists | Merit lists | uhs merit list 2027, closing merit, college merit | /mdcat/merit-list, /medical-colleges/* |

## The day PMDC issues a notice

1. `lib/public.ts`: `next` (`announced`, `status`, `talk`) and `checked` / `checkedText`.
2. `/mdcat/2027`: the registration section (dates and fee) and the facts row.
3. `/guides/how-to-register-for-mdcat`: the dates, fee and steps; set `updated`.
4. `/mdcat/syllabus`: only if the syllabus changed.

## Test day

1. Publish the paper page as for every earlier year: migration with the questions, `lib/public-data.json` via `scripts/public-samples.mjs`, a page under `app/mdcat/past-paper-<year>`.
2. Move the year: `site.season` in `lib/site.ts`, `next.year` in `lib/public.ts`, and the titles that name a year in `lib/guides.tsx` (fee, colleges, top colleges, expected merit, registration, MDCAT with FSc) and `/mdcat/2027` (add `/mdcat/2028` and link the old page to it).
3. Resubmit the sitemap in Search Console and request indexing for the paper page.

## Result day and merit lists

1. `lib/public.ts`: the new year's `merit` (UHS) and `meritKmu` (KMU) figures; last year's move to the `before` column.
2. `/guides/mdcat-expected-merit-2027`: retitle for the next year once the real figures are in.

## Every month

Export Search Console (Performance, last 3 months). Look for queries at positions 5 to 20 and for Google Trends rising terms for mdcat, nums, aggregate calculator and past papers.
