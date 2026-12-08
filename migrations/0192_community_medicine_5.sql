-- PGET Paper I and FCPS Part 1: Community Medicine, Epidemiology, 20 questions (CMD-0081 to CMD-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0081', 'Community Medicine', 'Epidemiology', 'Epidemic patterns', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'An epidemic curve of an outbreak of jaundice in a town shows a single sharp peak with all cases occurring within one incubation period, then a rapid fall to zero. What does this pattern indicate, and which agent and vehicle best fit it?', '["A propagated outbreak; hepatitis B spreading person to person", "An endemic plateau; chronic hepatitis C in the community", "A continuous common source outbreak; ongoing contamination over months", "A seasonal cyclical pattern; influenza-related hepatitis", "A point source outbreak; hepatitis A or E from a single contaminated water or food source"]', 0, 4, '## Reading the epidemic curve

| Pattern | Shape | Meaning |
|---|---|---|
| **Point source** | single sharp peak, all cases within one incubation period | everyone exposed at one brief moment |
| Continuous common source | prolonged plateau, cases over many incubation periods | exposure continues |
| Intermittent common source | irregular peaks | exposure recurs |
| Propagated (progressive) | successive peaks, each one incubation period apart, progressively larger | person-to-person spread |

A single sharp peak contained within one incubation period is the signature of a **point source**: a wedding meal, a single contaminated water tank, one batch of food.

```flow
One brief exposure
-> cases appear after the incubation period
-> spread of onsets reflects the RANGE of incubation
-> curve rises steeply, peaks, falls fast
-> no secondary waves
```

For jaundice in a town with a shared water supply, the agents to think of are hepatitis A and hepatitis E, both faeco-oral and both capable of large water-borne outbreaks. Hepatitis E deserves particular attention in Pakistan, because it causes a high case fatality in pregnant women, approaching 20%, through fulminant hepatic failure.

> Key point: the width of the curve lets you estimate the incubation period, and the incubation period narrows the list of agents. Working backwards from the peak by one mean incubation period points to the probable time of exposure, which is how the vehicle is identified.

## Why the absence of secondary waves matters

Hepatitis A and E do spread person to person by the faeco-oral route, so a point-source outbreak can be followed by a smaller second wave of household cases. A curve that falls cleanly to zero suggests the source was removed and secondary spread was limited, which is what good hygiene advice and safe water restoration achieve.

## The epidemiological triad and the terms

| Term | Definition |
|---|---|
| Endemic | constant presence at expected levels in a population |
| Hyperendemic | persistently high levels |
| Sporadic | scattered, irregular cases |
| Epidemic (outbreak) | occurrence clearly in excess of expectancy |
| Pandemic | an epidemic over several countries or continents |
| Exotic | imported from elsewhere |
| Zoonosis | transmissible from animals to humans |', '{"0": "A propagated outbreak shows successive waves one incubation period apart, because each generation of cases infects the next. Hepatitis B is also blood-borne and sexually transmitted, so it does not produce town-wide outbreaks from a shared vehicle.\n\n**Would be correct if** the curve showed a series of progressively larger peaks spaced by the incubation period, as in measles or in an outbreak spread by close contact.", "1": "Endemic transmission is not an epidemic at all and would produce a flat background rather than a peak. Hepatitis C is blood-borne and chronic, so it does not present as an acute jaundice outbreak.\n\n**Would be correct if** the question described a steady background incidence with no excess over expectation.", "2": "A continuous common source produces a prolonged plateau, with new cases appearing for as long as the contamination persists, so it would span several incubation periods rather than one.\n\n**Would be correct if** cases had continued for months, as happens with a persistently contaminated well or an unrepaired sewage cross-connection.", "3": "Influenza does not cause jaundice, and a seasonal cyclical pattern is a recurring annual rise, not a single contained peak.\n\n**Would be correct if** the question described annual winter peaks of respiratory illness, which is the classic seasonal pattern."}'),
  ('CMD-0082', 'Community Medicine', 'Epidemiology', 'Surveillance', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which statement correctly contrasts active and passive surveillance, and gives the circumstance in which active surveillance is justified despite its cost?', '["Active surveillance means waiting for notifications; passive means searching for cases, and passive is used in outbreaks", "The two are the same, differing only in the forms used", "Active surveillance is cheaper than passive because it needs no reporting network", "Passive surveillance relies on routine reporting by providers and is cheap but incomplete; active surveillance involves deliberately seeking cases and is justified during an outbreak or in an eradication programme", "Passive surveillance is more sensitive than active surveillance because it covers all facilities"]', 3, 3, '## The two modes

| | Passive | Active |
|---|---|---|
| Who initiates | the reporting provider | the health authority |
| Method | routine notification forms, laboratory reports | telephoning facilities, visiting, reviewing registers, searching the community |
| Cost | low | high |
| Completeness | **incomplete**, often badly so | high |
| Timeliness | variable | good |
| Sustainability | indefinite | short bursts only |
| Use | continuous routine monitoring of trends | outbreaks, eradication, new or re-emerging disease, verifying elimination |

```flow
Routine times
-> passive surveillance, cheap, good enough for trends
Outbreak, eradication endgame, or a new pathogen
-> ADD active case finding
-> house-to-house search, register review, ring investigation
```

Active surveillance is central to polio eradication: every case of acute flaccid paralysis is actively sought, investigated and stool-tested, because passive reporting alone would miss cases in exactly the under-served populations where the virus persists. It is also used to verify measles elimination and to search for cases during a cholera or dengue outbreak.

> Key point: passive surveillance under-reports, and it under-reports unevenly, worst where services are weakest. That is precisely where disease is most likely, so passive data systematically understate the burden in the places that matter most.

## Attributes of a surveillance system

| Attribute | Question |
|---|---|
| Sensitivity | what proportion of true cases are captured? |
| Specificity | what proportion of reports are true cases? |
| Timeliness | how quickly does information reach those who can act? |
| Representativeness | does it reflect the whole population? |
| Simplicity | can busy staff use it? |
| Flexibility | can it accommodate a new disease? |
| Acceptability | do providers cooperate? |
| Usefulness | does it lead to action? |

## Other forms worth distinguishing

| Form | Description |
|---|---|
| Sentinel surveillance | selected high-quality reporting sites, good for trends, not for rare events |
| Sentinel event | a single occurrence signalling a system failure, such as a maternal death |
| Syndromic surveillance | reporting by syndrome rather than diagnosis, fast, used in emergencies and after disasters |
| Laboratory-based | reporting from laboratory results, specific but misses untested cases |
| Environmental | sewage testing for poliovirus; a form of active surveillance without patients |', '{"0": "The definitions are exactly reversed. Passive means waiting for reports to arrive; active means going out to find cases. Outbreaks require active, not passive, case finding.\n\n**Would be correct if** the labels were swapped.", "1": "The difference is fundamental, not clerical: it is about who takes the initiative in finding cases, which determines completeness, cost and the kind of question the data can answer.\n\n**Would be correct if** nothing: the distinction is one of method, not paperwork.", "2": "Active surveillance is substantially more expensive, since it consumes staff time in visiting, telephoning and searching. Its justification is completeness, not economy.\n\n**Would be correct if** nothing: the cost ranking is the other way round, which is precisely why active surveillance is used selectively.", "4": "Covering all facilities in principle is not the same as capturing cases in practice. Passive systems have low sensitivity because reporting depends on busy clinicians completing forms with no immediate benefit to themselves.\n\n**Would be correct if** the comparison were of **coverage of facilities** rather than sensitivity for cases, where a national passive system does nominally include every facility."}'),
  ('CMD-0083', 'Community Medicine', 'Epidemiology', 'Herd immunity', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A disease has a basic reproduction number of 15. What proportion of the population must be immune to interrupt sustained transmission, and which disease does this figure describe?', '["About 50%; influenza", "About 67%; rubella", "About 85%; diphtheria", "About 93%; measles", "About 99%; smallpox"]', 3, 3, '## The herd immunity threshold

Herd immunity threshold = 1 - (1 / R0)

For R0 = 15: 1 - 1/15 = 1 - 0.067 = **0.933**, about 93%.

| Disease | R0, roughly | Threshold |
|---|---|---|
| Measles | 12-18 | 92-95% |
| Pertussis | 12-17 | 92-94% |
| Diphtheria | 6-7 | 83-86% |
| Rubella | 6-7 | 83-86% |
| Mumps | 4-7 | 75-86% |
| Polio | 5-7 | 80-86% |
| Smallpox | 5-7 | 80-85% |
| Influenza (seasonal) | 1.5-2 | 33-50% |

An R0 of 15 is in the measles range, and measles has the highest herd immunity threshold of the routinely vaccinated childhood diseases. That is the whole reason measles is the first disease to return when coverage slips, and why it is used as a sensitive indicator of programme performance.

```flow
R0 = 15
-> each case infects 15 susceptibles in a fully susceptible population
-> to stop spread, 14 of every 15 contacts must be immune
-> threshold = 14/15 = 93%
```

> Key point: the threshold is for **immunity**, not for doses given. If vaccine effectiveness is 90%, then coverage must be 93/90 = above 100% to reach the threshold with one dose, which is arithmetically impossible. That is why measles needs two doses: the second rescues the primary failures.

## Why herd immunity matters beyond the vaccinated

Herd immunity protects those who cannot be vaccinated: infants too young, children with immunodeficiency or on chemotherapy, pregnant women in the case of live vaccines. It only works for diseases transmitted person to person.

| Herd immunity does not apply when |
|---|
| The disease has a non-human reservoir (tetanus from soil, rabies from dogs) |
| Transmission is not person to person |
| Immunity is short lived or the organism changes antigenically |

Tetanus vaccination protects only the person vaccinated, which is why there is no coverage threshold for it and why every individual, including every pregnant woman, must be immunised.

## Clustering defeats averages

A district with 93% average coverage can still have measles outbreaks if the unvaccinated are **clustered**, in one neighbourhood, one community or one school. Transmission depends on local susceptibility, not national averages, which is why microplanning and mapping of missed communities matter more than a headline coverage figure.', '{"0": "50% corresponds to an R0 of about 2, which is in the seasonal influenza range. Influenza also evades herd immunity through antigenic drift and shift, so a stable threshold is not a useful concept for it.\n\n**Would be correct if** R0 were 2.", "1": "67% corresponds to an R0 of 3. Rubella''s R0 is around 6 to 7, giving a threshold of 83 to 86%, so neither the figure nor the disease matches.\n\n**Would be correct if** R0 were 3.", "2": "85% corresponds to an R0 of about 6.7, which is indeed the diphtheria range, so the pairing is internally sensible. But the question specifies R0 = 15, which gives 93%.\n\n**Would be correct if** R0 were 6 to 7, where diphtheria and rubella both sit.", "4": "99% would require an R0 of 100, far higher than any human infectious disease. Smallpox had an R0 of 5 to 7 and was eradicated without ever achieving 99% population immunity, because surveillance and ring containment did the work.\n\n**Would be correct if** nothing: no human pathogen has an R0 near 100."}'),
  ('CMD-0084', 'Community Medicine', 'Epidemiology', 'Diagnostic test evaluation', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Two tests are available for a condition. Test A has sensitivity 98% and specificity 70%; test B has sensitivity 70% and specificity 98%. Which test should be used first in a sequential strategy, and why?', '["Test B first, because a specific test avoids alarming patients unnecessarily", "Test A first, because a highly sensitive test used first minimises missed cases, and the subsequent specific test removes the false positives", "Either, since the order of two tests does not affect the final result", "Test B first, because specificity is always more important than sensitivity", "Neither; both tests should be done simultaneously in all patients and any positive accepted"]', 1, 1, '## Sequential testing: sensitive first, specific second

| Test used | Purpose | Rule of thumb |
|---|---|---|
| High sensitivity | **rule out** disease when negative | SnNout: a Sensitive test, when Negative, rules out |
| High specificity | **rule in** disease when positive | SpPin: a Specific test, when Positive, rules in |

So the sensitive test comes first to catch nearly every case, accepting many false positives. The specific test is then applied only to those who screened positive, and it discards the false positives.

```flow
Whole population
-> TEST A (sens 98%): almost no case missed, many false positives
-> only the A-positives
-> TEST B (spec 98%): false positives eliminated
=> final result: high sensitivity AND high specificity,
   with test B performed on only a fraction of people
```

| Combination | Net effect |
|---|---|
| Sequential (series): positive on both required | sensitivity falls, **specificity rises** |
| Parallel: positive on either accepted | **sensitivity rises**, specificity falls |

> Key point: this is the structure of HIV testing (sensitive immunoassay, then a confirmatory specific assay), of cervical screening (HPV test, then cytology or colposcopy), and of newborn screening generally. It also conserves resources, because the expensive confirmatory test is applied to few people.

## Why a missed case is usually worse than a false alarm at the screening stage

| Error at screening | Consequence |
|---|---|
| False negative | the patient is reassured and leaves; the disease progresses undetected until symptoms |
| False positive | anxiety and a further test, which then corrects the error |

The false negative is the irretrievable error, because nothing downstream will catch it. The false positive is retrievable, which is exactly what the second test does. This asymmetry is why screening tests are chosen for sensitivity.

## The quantities, and what each answers

| Quantity | Formula | Question answered |
|---|---|---|
| Sensitivity | TP / (TP + FN) | of those with disease, how many test positive? |
| Specificity | TN / (TN + FP) | of those without, how many test negative? |
| PPV | TP / (TP + FP) | of those testing positive, how many have disease? |
| NPV | TN / (TN + FN) | of those testing negative, how many are free of it? |
| Likelihood ratio + | sens / (1 - spec) | how much does a positive shift the odds? |
| Accuracy | (TP + TN) / total | overall agreement, misleading when prevalence is low |', '{"0": "Avoiding unnecessary anxiety is a genuine consideration, and it is why confirmatory testing should be rapid. But putting the specific test first means 30% of true cases test negative and are discharged, and nothing downstream recovers them.\n\n**Would be correct if** the purpose were confirmation of an already suspected diagnosis rather than initial case finding.", "2": "Order matters a great deal. Sensitive-then-specific finds nearly all cases and ends with few false positives. Specific-then-sensitive loses 30% of cases at the first step permanently, and the second test is applied to a population already stripped of most true cases.\n\n**Would be correct if** both tests had identical sensitivity and specificity, where order would indeed be immaterial.", "3": "Neither property is universally more important: it depends on the consequence of each error. Sensitivity matters most when missing a case is dangerous and treatable; specificity matters most when the consequence of a false positive is harmful, such as unnecessary surgery or a stigmatising diagnosis.\n\n**Would be correct if** the context were one where a false positive caused serious harm, such as labelling someone with a diagnosis that cannot be undone.", "4": "Accepting any positive is parallel testing, which maximises sensitivity but drives specificity down: with test A at 70% and test B at 98% specificity, the combined specificity falls below either. It also costs the most, since both tests are done on everyone.\n\n**Would be correct if** missing a case were catastrophic and false positives were almost costless, where parallel testing maximises detection."}'),
  ('CMD-0085', 'Community Medicine', 'Epidemiology', 'Standardisation of rates', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'District A has a crude death rate of 11 per 1,000 and District B has 7 per 1,000. After age standardisation, District A''s rate is 6 per 1,000 and District B''s is 9 per 1,000. What explains this reversal?', '["The standardisation was performed incorrectly, since standardised rates cannot reverse a crude comparison", "District A has an older population; once the age structures are made comparable, District A''s mortality is actually lower at each age", "District A has better case fatality but worse incidence", "District B has more migration, which cannot be standardised for", "Crude rates are always more accurate because they use the actual population"]', 1, 1, '## Why crude rates mislead

A crude death rate is the overall deaths divided by the total population, and it is heavily influenced by **age structure**, because the risk of death rises steeply with age. A district with many elderly people will have a high crude death rate even if its health services are excellent.

```flow
District A: many elderly
-> many deaths occur simply because of age
-> high CRUDE rate
-> but at each AGE BAND, mortality is low
-> low STANDARDISED rate
```

| Rate | What it reflects |
|---|---|
| Crude | the actual burden on services, but confounded by age structure |
| Age-specific | mortality within one age band; the raw material |
| Age-standardised | what the rate would be if both districts had the same age structure: **comparable** |

So the reversal is not a paradox but the expected finding when the two populations have very different age structures. It is confounding by age, removed by standardisation.

> Key point: use crude rates to plan services, because they describe the real workload. Use standardised rates to compare populations, because only they remove the effect of differing age structures. Reporting one when the other is needed is a common and consequential error.

## The two methods

| Method | How | Yields |
|---|---|---|
| **Direct** | apply each population''s age-specific rates to one standard population | standardised rates, directly comparable |
| **Indirect** | apply a standard set of age-specific rates to each population''s age structure | expected deaths, hence the standardised mortality ratio |

| | Needs |
|---|---|
| Direct | age-specific rates for each study population |
| Indirect | only total deaths and age structure; used when age-specific rates are unreliable or numbers are small |

The standardised mortality ratio is observed deaths divided by expected deaths, times 100. An SMR of 100 means mortality as expected; 130 means 30% higher than the standard population would predict.

## Other uses of the same logic

The reasoning extends beyond age: rates can be standardised for sex, social class, parity or case mix. Hospital mortality comparisons are meaningless without case-mix adjustment, for exactly the reason that district mortality comparisons are meaningless without age standardisation: a tertiary centre receiving the sickest patients will look worse on crude figures while performing better at every level of severity.', '{"0": "Reversal is a well-recognised and legitimate outcome of standardisation, not evidence of error. It occurs whenever the confounding by age is strong enough to outweigh the difference in age-specific rates.\n\n**Would be correct if** the standardised rates had been computed against different standard populations for the two districts, which would indeed invalidate the comparison.", "2": "Case fatality and incidence are different quantities from mortality rate, and nothing in the data distinguishes them. Standardisation adjusts for age structure, not for the balance between incidence and case fatality.\n\n**Would be correct if** the question provided incidence and case fatality separately, where the distinction between getting the disease and dying of it becomes meaningful.", "3": "Migration does affect population structure, and it is often the reason age structures differ, with young adults leaving rural districts. But its effect operates **through** age structure, which is precisely what standardisation corrects for.\n\n**Would be correct if** the issue were denominator inaccuracy from unrecorded migration, which standardisation cannot fix because it corrupts the population count itself.", "4": "Crude rates are accurate descriptions of the actual population''s experience, which is why they are used for service planning. They are not, however, valid for comparison between populations, which is a different purpose.\n\n**Would be correct if** the question asked which rate best describes the actual number of deaths a district''s services must deal with."}'),
  ('CMD-0086', 'Community Medicine', 'Biostatistics', 'Choice of statistical test', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A trial compares mean fall in HbA1c between three treatment groups. The data in each group are approximately normally distributed with similar variances. Which test should be used, and what does a significant result tell you?', '["Three separate independent-samples t tests; each p value can be interpreted at 0.05", "Chi-squared test, since there are three groups", "One-way analysis of variance; a significant result shows that not all group means are equal, without identifying which pair differs", "Paired t test, because the same outcome is measured in each group", "Mann-Whitney U test, which is the standard test for three groups"]', 2, 2, '## Matching test to data

| Outcome | Two independent groups | More than two independent groups | Paired or repeated |
|---|---|---|---|
| Continuous, normal | independent t test | **one-way ANOVA** | paired t test; repeated-measures ANOVA |
| Continuous, non-normal | Mann-Whitney U | Kruskal-Wallis | Wilcoxon signed rank; Friedman |
| Categorical | chi-squared, or Fisher exact | chi-squared | McNemar |
| Time to event | log rank | log rank | - |

Three independent groups with a continuous, normally distributed outcome and similar variances is the textbook setting for **one-way analysis of variance**.

## What ANOVA tests, and what it does not

The null hypothesis is that all group means are equal. A significant F statistic rejects that, which means **at least one** mean differs from at least one other. It does not say which.

```flow
ANOVA significant
-> "the means are not all equal"
-> now run POST HOC pairwise comparisons
   (Tukey, Bonferroni, Scheffe)
-> these adjust for multiplicity
-> identify WHICH pairs differ
```

> Key point: running three separate t tests instead of ANOVA inflates the type I error. With three comparisons at alpha 0.05, the probability of at least one false positive is 1 - 0.95 cubed, about 14%, not 5%. With ten comparisons it approaches 40%. This is the multiple comparisons problem, and ANOVA followed by adjusted post hoc tests is the correct response.

## The assumptions of ANOVA

| Assumption | Check |
|---|---|
| Independent observations | by design |
| Normally distributed residuals | histogram, Q-Q plot, Shapiro-Wilk |
| Homogeneity of variance | Levene''s test |

If variances differ markedly or the data are skewed, use the Kruskal-Wallis test, the non-parametric equivalent, which compares mean ranks rather than means.

## What F actually is

F is the ratio of between-group variance to within-group variance. If the groups genuinely differ, the variation between group means is large relative to the scatter within groups, so F is large. If they do not, F is close to 1.', '{"0": "Three pairwise t tests at 0.05 each give a family-wise error rate of about 14%, so a spurious significant result becomes likely. If pairwise t tests are used, the threshold must be adjusted, for example to 0.0167 by Bonferroni.\n\n**Would be correct if** only two groups existed, where a single t test is exactly right.", "1": "Chi-squared is for categorical outcomes, comparing observed and expected frequencies. The outcome here is a continuous change in HbA1c, so chi-squared cannot be applied without discarding most of the information by categorising it.\n\n**Would be correct if** the outcome were categorical, such as the proportion in each group reaching an HbA1c target.", "3": "A paired test is for measurements on the same individuals, such as before and after in one group. Here three different groups of patients are compared, so the observations are independent, not paired.\n\n**Would be correct if** the comparison were each patient''s HbA1c before versus after treatment within a single group.", "4": "The Mann-Whitney U test compares **two** independent groups of non-normal data. Its extension to more than two groups is the Kruskal-Wallis test.\n\n**Would be correct if** there were two groups with markedly skewed data, where Mann-Whitney is the appropriate choice."}'),
  ('CMD-0087', 'Community Medicine', 'Biostatistics', 'Confidence intervals', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A survey of 400 adults finds that 25% are hypertensive. The 95% confidence interval is approximately 21% to 29%. Which interpretation is correct?', '["There is a 95% probability that any individual adult has a prevalence between 21% and 29%", "If the survey were repeated many times, 95% of such intervals would contain the true population prevalence; here the data are compatible with a true prevalence between about 21% and 29%", "95% of the 400 adults surveyed had blood pressures in this range", "The true prevalence has a 95% chance of being exactly 25%", "The interval shows that 5% of the sample was measured incorrectly"]', 1, 1, '## What a confidence interval is

The interval is a statement about the **estimate**, not about individuals. The procedure that generated it has the property that 95% of intervals constructed this way, over many repetitions, would contain the true parameter. In practice it is read as the range of values for the population prevalence that the data are reasonably compatible with.

```flow
Sample of 400, p = 0.25
-> standard error = sqrt(p(1-p)/n)
 = sqrt(0.25 x 0.75 / 400) = sqrt(0.000469) = 0.0217
-> 95% CI = 0.25 ± 1.96 x 0.0217
 = 0.25 ± 0.0425
 = 21% to 29%
```

## Width depends on sample size

| n | Standard error | Approximate 95% CI around 25% |
|---|---|---|
| 100 | 4.3% | 17% to 33% |
| 400 | 2.2% | 21% to 29% |
| 1,600 | 1.1% | 23% to 27% |
| 6,400 | 0.5% | 24% to 26% |

Quadrupling the sample halves the interval width, because the standard error depends on the square root of n. This is the law of diminishing returns in survey design: precision becomes expensive.

> Key point: a confidence interval conveys more than a p value, because it shows both whether an effect is present and how large it might plausibly be. An interval that excludes the null value corresponds to p below 0.05, but the interval additionally shows whether the compatible range includes clinically important values.

## Confidence interval versus reference range

| | Describes |
|---|---|
| Confidence interval | the precision of an estimate of a parameter; narrows as n rises |
| Reference range (mean ± 2 SD) | the spread of individuals; does **not** narrow as n rises |

Confusing them is a frequent error. A larger survey gives a more precise estimate of mean blood pressure, but the spread of blood pressures among individuals is a property of the population and does not shrink.', '{"0": "The interval refers to the population prevalence, a single fixed number, not to individuals. An individual is either hypertensive or not; they do not have a prevalence.\n\n**Would be correct if** nothing: this confuses a population parameter with an individual characteristic.", "2": "That would describe the distribution of measurements within the sample, which is what a reference range or the interquartile range of blood pressures would convey, not a confidence interval around a proportion.\n\n**Would be correct if** the question concerned the range containing the central 95% of individual blood pressure values.", "3": "The point estimate is 25%, but there is no probability that the true value is exactly 25%; indeed for a continuous parameter the probability of any exact value is zero. The interval exists precisely because the point estimate is uncertain.\n\n**Would be correct if** nothing: the interval expresses uncertainty about the estimate, not confidence in its exactness.", "4": "The 5% refers to the long-run proportion of such intervals that would fail to contain the true value, which arises from sampling variation, not from measurement error. Measurement error is a separate problem that confidence intervals do not capture at all.\n\n**Would be correct if** nothing: sampling error and measurement error are distinct, and the interval addresses only the former."}'),
  ('CMD-0088', 'Community Medicine', 'Biostatistics', 'Sample size and power', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A trial is planned to detect a 10% absolute difference in cure rate between two treatments, with 80% power at a two-sided alpha of 0.05. If the investigators decide instead to detect a 5% difference, keeping power and alpha the same, what happens to the required sample size?', '["It increases roughly fourfold, because the required sample size is inversely proportional to the square of the difference to be detected", "It doubles, because the difference has halved", "It halves, because a smaller difference is easier to detect", "It is unchanged, because sample size depends only on power and alpha", "It increases roughly eightfold, because of the cube relationship"]', 0, 0, '## The relationship

For comparing two proportions, sample size per group is approximately:

n = (Z-alpha/2 + Z-beta) squared x [p1(1-p1) + p2(1-p2)] / (p1 - p2) squared

The difference to be detected appears in the **denominator, squared**. Halving it therefore multiplies the sample size by 2 squared = **4**.

| Difference to detect | Relative sample size |
|---|---|
| 20% | 1 |
| 10% | 4 |
| 5% | 16 |
| 2.5% | 64 |

```flow
Smaller effect to detect
-> needs greater precision
-> smaller standard error
-> larger n, rising with the SQUARE of the reduction
```

> Key point: this is why detecting small effects is so expensive, and why trials of marginal improvements require thousands of participants. It is also why an underpowered trial of a small effect is close to worthless: it will almost certainly fail to reach significance whatever the truth, and if it does reach significance the effect estimate is likely to be exaggerated.

## The four quantities that determine sample size

| Quantity | Effect of increasing it on n |
|---|---|
| Effect size to be detected | n falls (as the square) |
| Power (1 - beta) | n rises |
| Significance level alpha | n falls as alpha is loosened |
| Variability of the outcome | n rises |

| Z values commonly used |
|---|
| alpha 0.05 two-sided: Z = 1.96 |
| alpha 0.01 two-sided: Z = 2.576 |
| power 80%: Z = 0.84 |
| power 90%: Z = 1.28 |

Raising power from 80% to 90% multiplies n by about (1.96 + 1.28)² / (1.96 + 0.84)², roughly 1.34, so a third more participants.

## Practical additions

The calculated number is the number needed with **complete data**. The recruited number must be inflated for expected loss to follow-up and non-adherence, so a 20% expected dropout means dividing by 0.8. In cluster-randomised designs it must also be multiplied by the design effect.

> Key point: the single most important determinant of sample size is the smallest difference that would matter clinically. That is a clinical judgement, not a statistical one, and it must be made before the calculation, never after seeing the data.', '{"1": "This treats the relationship as linear. The difference appears squared in the denominator, so halving it quadruples rather than doubles the requirement.\n\n**Would be correct if** sample size were inversely proportional to the first power of the difference, which it is not.", "2": "The direction is reversed. A smaller difference is **harder** to detect, because it is more easily hidden by random variation, so it requires more data, not less.\n\n**Would be correct if** the aim were to detect a larger difference, where the sample size would indeed fall.", "3": "Power and alpha are two of four determinants. Effect size and outcome variability are equally essential, and a calculation cannot be performed without them.\n\n**Would be correct if** nothing: sample size cannot be computed from power and alpha alone.", "4": "There is no cube relationship. The exponent is two, arising from the square of the difference in the denominator of the formula.\n\n**Would be correct if** nothing: the relationship is quadratic, not cubic."}'),
  ('CMD-0089', 'Community Medicine', 'Biostatistics', 'Survival analysis', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A cancer trial follows patients for five years. Some are lost to follow-up and some are still alive at the end of the study. Which analytical method handles these observations correctly, and what is the term for them?', '["A simple proportion of deaths over total enrolled; such patients should be excluded from the denominator", "Chi-squared test on the final vital status, counting unknown outcomes as deaths", "Paired t test on survival time, with the study end date used for those still alive", "Kaplan-Meier survival analysis; such observations are censored and contribute information up to the point they were last known to be alive", "Logistic regression on five-year mortality, treating lost patients as survivors"]', 3, 3, '## Censoring

A patient who is still alive at the end of the study, or who is lost to follow-up, has a survival time that is **known to exceed** a certain value but is otherwise unknown. Such an observation is **right censored**.

| Observation | Information it carries |
|---|---|
| Died at 14 months | exact event time |
| Alive at study end (60 months) | survived at least 60 months |
| Lost after 22 months | survived at least 22 months |

Discarding censored patients throws away real information and biases the result. Counting them as deaths biases the other way. Kaplan-Meier analysis uses them correctly: each censored patient remains in the denominator, the number at risk, until the moment of censoring and is then removed without counting as an event.

```flow
Kaplan-Meier
-> at each time a death occurs, compute the conditional
   probability of surviving that instant
-> multiply these probabilities over time
-> gives the stepwise survival curve
-> censored patients shown as tick marks, leave the risk set
```

| Method | Use |
|---|---|
| Kaplan-Meier | estimate and plot survival over time |
| Log rank test | compare two or more survival curves |
| Cox proportional hazards regression | effect of several covariates on the hazard, giving hazard ratios |

> Key point: the Kaplan-Meier estimate assumes censoring is **non-informative**, that is, patients lost to follow-up had the same prognosis as those who remained. If patients are lost because they became too ill to attend, this assumption fails and survival is overestimated. Heavy loss to follow-up therefore undermines the analysis however it is handled.

## Why not just report five-year survival

A single proportion at five years discards the shape of the curve. Two treatments can have identical five-year survival while one delays deaths considerably and the other does not. The curve, the median survival and the hazard ratio together describe what actually happened.

## Reading the curve

| Feature | Meaning |
|---|---|
| Steep early drop | high early mortality, as in untreated aggressive disease |
| Plateau | a cured fraction |
| Median survival | time at which the curve crosses 50% |
| Crossing curves | the proportional hazards assumption is violated; a single hazard ratio is misleading |
| Wide confidence bands at the right | few patients remain at risk; late estimates are unreliable |', '{"0": "Excluding patients still alive or lost removes most of the information in a survival study and would make a trial with good survival look worse, since only those who died would be counted.\n\n**Would be correct if** every patient had been followed to death, where a simple proportion would be complete, although it would still ignore timing.", "1": "Counting unknown outcomes as deaths assumes the worst for everyone lost, which biases survival downward and discards the time already survived. It also converts a time-to-event question into a binary one, losing the timing entirely.\n\n**Would be correct if** nothing, although a worst-case sensitivity analysis along these lines is sometimes reported to test robustness.", "2": "A paired test is for two measurements on the same individual, which does not apply, and assigning the study end date as the survival time for those still alive treats censored times as event times, which systematically understates survival.\n\n**Would be correct if** nothing: the design is not paired and the censoring is mishandled.", "4": "Logistic regression on five-year mortality is a legitimate analysis when every patient has complete five-year follow-up, and it yields odds ratios. It cannot accommodate censoring, and treating those lost as survivors biases the result optimistically.\n\n**Would be correct if** all patients had complete five-year follow-up and only the binary outcome at five years were of interest."}'),
  ('CMD-0090', 'Community Medicine', 'Biostatistics', 'Vital statistics', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district has a population of 500,000, with 12,000 live births, 3,500 deaths and 120,000 women aged 15 to 49 in a year. Which of these quantities is the general fertility rate, and what is its value?', '["Live births per 1,000 total population, which is 24", "Live births per 1,000 married women, which is 120", "The average number of children a woman will bear, which is 2.4", "Live births minus deaths per 1,000 population, which is 17", "Live births per 1,000 women aged 15-49, which is 100"]', 0, 4, '## The fertility measures distinguished

| Measure | Numerator | Denominator | Value here |
|---|---|---|---|
| Crude birth rate | live births | total population, per 1,000 | 12,000/500,000 x 1,000 = **24** |
| **General fertility rate** | live births | **women 15-49**, per 1,000 | 12,000/120,000 x 1,000 = **100** |
| Age-specific fertility rate | live births to women of an age group | women of that age group | - |
| Total fertility rate | sum of age-specific rates x interval | - | children per woman over her reproductive life |
| Gross reproduction rate | as TFR but female births only | - | daughters per woman |
| Net reproduction rate | GRR allowing for female mortality | - | surviving daughters per woman |

The general fertility rate is 12,000 / 120,000 x 1,000 = **100 per 1,000 women aged 15-49**.

```flow
Crude birth rate: births per total population
-> affected by age and sex structure
General fertility rate: births per woman of reproductive age
-> restricts the denominator to those who can conceive
-> a better measure of fertility itself
```

> Key point: the general fertility rate is preferred to the crude birth rate when comparing populations, for the same reason that standardised death rates are preferred to crude ones: it removes the distorting effect of population structure by restricting the denominator to those actually at risk of the event.

## The other rates from these data

| Rate | Calculation | Value |
|---|---|---|
| Crude death rate | 3,500/500,000 x 1,000 | 7 per 1,000 |
| Natural increase | 24 - 7 | 17 per 1,000, or 1.7% per year |
| Doubling time | roughly 70 / 1.7 | about 41 years |

## Total fertility rate and replacement level

The total fertility rate is the number of children a woman would bear if she experienced the current age-specific rates throughout her reproductive life. **Replacement level is about 2.1** in a low-mortality population, the extra 0.1 accounting for girls who die before reaching reproductive age. Pakistan''s total fertility rate has fallen substantially over recent decades but remains above replacement, which is why the population continues to grow and why the age structure remains young.

## Demographic transition

| Stage | Birth rate | Death rate | Growth |
|---|---|---|---|
| 1 High stationary | high | high | minimal |
| 2 Early expanding | high | falling | rapid rise |
| 3 Late expanding | falling | low | still rising, slower |
| 4 Low stationary | low | low | minimal |
| 5 Declining | very low | low | shrinking, ageing |

Pakistan sits in late stage 2 to stage 3, which produces a large youth bulge and a period during which the dependency ratio falls, the so-called demographic dividend, realisable only if education and employment keep pace.', '{"0": "24 per 1,000 is the crude birth rate, which uses the whole population as its denominator and is therefore influenced by the age and sex composition.\n\n**Would be correct if** the question asked for the crude birth rate.", "1": "The marital fertility rate uses married women as the denominator, and no figure for married women is given, so this cannot be computed. 120 is not derivable from the data as stated.\n\n**Would be correct if** the number of married women of reproductive age had been supplied and the marital fertility rate requested.", "2": "2.4 would be a total fertility rate, which cannot be calculated from these data: it requires age-specific fertility rates across the reproductive age bands, not a single aggregate figure.\n\n**Would be correct if** age-specific fertility rates were supplied and their sum multiplied by the age interval.", "3": "Births minus deaths per 1,000 is the rate of natural increase, which here is 24 - 7 = 17 per 1,000. That is a growth measure, not a fertility measure.\n\n**Would be correct if** the question asked for the rate of natural increase."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0091', 'Community Medicine', 'Communicable diseases', 'HIV prevention', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district reports a rising HIV prevalence among people who inject drugs, with 85% of new diagnoses in that group. Which intervention package has the strongest evidence of reducing HIV transmission in this population?', '["Mandatory testing of all people who inject drugs, with detention of those found positive", "Mass condom distribution alone", "Needle and syringe programmes with opioid substitution therapy, HIV testing and immediate antiretroviral treatment", "Blood screening of all transfusions in the district", "Antiretroviral treatment of pregnant women only"]', 2, 2, '## The evidence-based package for injecting drug use

| Component | Mechanism |
|---|---|
| **Needle and syringe programmes** | removes sharing of injecting equipment, the transmission route |
| **Opioid substitution therapy** (methadone, buprenorphine) | reduces injecting frequency, retains people in care |
| HIV testing and counselling | finds infection early |
| Immediate antiretroviral therapy | treatment as prevention: suppressed viral load means negligible onward transmission |
| Pre-exposure prophylaxis for those at ongoing risk | protects the uninfected |
| Hepatitis B vaccination, hepatitis C testing and treatment | the same route transmits both |
| Naloxone distribution | prevents overdose death |
| Condoms and sexual health services | sexual transmission also occurs |

This is the WHO comprehensive package of harm reduction, and the evidence for needle and syringe programmes plus opioid substitution is strong and consistent across many settings.

```flow
Shared needle
-> direct blood inoculation, the most efficient HIV route
=> remove sharing (clean equipment)
+ reduce injecting (substitution therapy)
+ suppress viral load (ART)
-> transmission collapses
```

| Route | Risk per exposure, roughly |
|---|---|
| Blood transfusion of infected unit | over 90% |
| Needle sharing | 0.6-0.8% |
| Needlestick injury, occupational | 0.3% |
| Receptive anal intercourse | 1-3% |
| Vaginal intercourse | 0.04-0.1% |
| Mother to child, no intervention | 15-45% |
| Mother to child, with ART | under 2% |

> Key point: a person on effective antiretroviral therapy with an undetectable viral load does not transmit HIV sexually. Treatment is prevention, which is why "test and treat" replaced CD4-based treatment thresholds, and why the 95-95-95 targets exist: 95% diagnosed, 95% of those on treatment, 95% of those virally suppressed.

## Why coercion fails

Mandatory testing and detention drive the population away from services, so infection is diagnosed later, treatment is interrupted and transmission continues underground. Every evaluation of punitive approaches to injecting drug use has found them counterproductive for HIV control, and they also breach the ethical requirements of voluntariness, confidentiality and counselling that underpin HIV testing policy worldwide.', '{"0": "Coercive testing and detention drive people away from health services, so cases are found later and treatment is interrupted. They also violate the principles of voluntary, confidential testing with counselling, and every evaluation has found them harmful to control.\n\n**Would be correct if** nothing: no public health authority recommends this approach, and it is specifically warned against.", "1": "Condoms are effective against sexual transmission and should be available, but they do nothing about the needle, which is the dominant route in this district.\n\n**Would be correct if** the epidemic were driven by sexual transmission, as in a generalised epidemic or among sex workers and their clients.", "3": "Universal blood screening is mandatory and essential, and unscreened transfusion carries the highest per-exposure risk of any route. But it does not address injecting equipment, which accounts for 85% of these diagnoses.\n\n**Would be correct if** the epidemiology pointed to transfusion-associated infection, as in settings with poorly screened or paid blood donation.", "4": "Prevention of mother-to-child transmission is a high priority and reduces transmission from 15-45% to under 2%, so it is never wrong to do. But it addresses a different population from the one driving this epidemic.\n\n**Would be correct if** the question concerned reducing paediatric HIV infection."}'),
  ('CMD-0092', 'Community Medicine', 'Communicable diseases', 'Measles and vaccine-preventable outbreaks', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A measles outbreak occurs in a union council where recorded coverage of the first measles dose is 88%. Which combination of factors most plausibly explains the outbreak despite this coverage, and what is the correct immediate response?', '["The vaccine must be ineffective and should be replaced with a different product", "The outbreak proves the children were vaccinated too early, so the schedule should move to 15 months", "Measles cannot occur at 88% coverage, so the cases must be rubella", "Nothing can be done once an outbreak begins except treat cases", "Coverage below the 92-95% herd immunity threshold, clustering of unvaccinated children, and primary vaccine failure; respond with an outbreak response immunisation campaign plus vitamin A and case management"]', 0, 4, '## Three reasons an outbreak occurs at 88% coverage

| Reason | Explanation |
|---|---|
| **Threshold not reached** | measles needs 92-95% immunity because R0 is 12-18 |
| **Clustering** | unvaccinated children concentrated in particular communities, so local susceptibility far exceeds the average |
| **Primary vaccine failure** | about 10-15% of children vaccinated at 9 months do not seroconvert, because residual maternal antibody interferes |

Immunity is therefore well below 88%: 88% coverage with 85% effectiveness gives roughly 75% immune, far short of the threshold.

```flow
88% coverage
x ~85% effectiveness at 9 months
= ~75% immune
-> well below the 92-95% needed
-> add clustering of the unvaccinated
-> outbreak
```

> Key point: this is exactly why the schedule contains a **second dose at 15 months**. It is not a booster in the usual sense; its purpose is to immunise the children in whom the first dose did not take.

## The outbreak response

| Action |
|---|
| Confirm the outbreak, with laboratory confirmation of a sample of cases |
| Line list cases: age, vaccination status, date of onset, location |
| Outbreak response immunisation in the affected and surrounding areas, including children not yet due |
| Vitamin A to every case: two doses, 24 hours apart, by age |
| Case management: nutrition, fluids, treatment of pneumonia, diarrhoea and otitis media |
| Isolation advice: avoid school and crowds for four days after rash onset |
| Search for missed communities and correct the underlying coverage gap |

Vitamin A reduces measles mortality substantially, because measles depletes vitamin A stores and precipitates corneal ulceration and blindness in the already marginally deficient.

## Complications that cause the deaths

| Complication | Timing |
|---|---|
| Pneumonia, viral or bacterial | commonest cause of death |
| Diarrhoea with dehydration | early |
| Otitis media | early |
| Keratitis, corneal ulceration, blindness | early, worse with vitamin A deficiency |
| Acute post-infectious encephalitis | about 1 in 1,000 |
| Subacute sclerosing panencephalitis | years later, invariably fatal |
| Immune amnesia, with raised mortality from other infections | months to years afterwards |

## Why recorded coverage may itself be wrong

Administrative coverage depends on a denominator estimated from an old census, and it counts doses given rather than doses effective. A coverage survey, not the administrative figure, tells you what immunity really is.', '{"0": "Measles vaccine is highly effective, giving about 85% seroconversion at 9 months and 95% or more at 12 months and above, with lifelong immunity in those who respond. Primary failure is expected and planned for, not evidence of a faulty product.\n\n**Would be correct if** a specific vaccine lot had been shown to have failed cold chain, where investigation of the lot and the cold chain would be warranted.", "1": "Moving the first dose to 15 months would raise seroconversion but would leave infants unprotected through 9 to 15 months, the period of highest measles mortality in a country where measles still circulates. The trade-off is deliberate.\n\n**Would be correct if** measles had been eliminated locally and the only remaining risk were importation, which is why high-income countries give the first dose at 12 to 15 months.", "2": "Outbreaks at this coverage are entirely expected, for the reasons above. Rubella is a real differential for a febrile rash and laboratory confirmation should be sought, but the premise that measles cannot occur at 88% coverage is wrong.\n\n**Would be correct if** laboratory testing had confirmed rubella rather than measles, which happens and is why confirmation matters.", "3": "A great deal can be done: outbreak response immunisation limits further spread, and vitamin A plus case management substantially reduces deaths among those already infected.\n\n**Would be correct if** nothing: therapeutic nihilism in a measles outbreak costs lives that vitamin A and case management would save."}'),
  ('CMD-0093', 'Community Medicine', 'Communicable diseases', 'Antimicrobial resistance', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A tertiary hospital finds that 70% of its Klebsiella pneumoniae isolates are resistant to third-generation cephalosporins and 30% to carbapenems. Which combination of measures addresses the problem at its roots?', '["Switching all empirical therapy to the broadest available agent to ensure cover", "Rotating antibiotic classes every month throughout the hospital", "An antimicrobial stewardship programme with a hospital antibiotic policy, plus rigorous infection prevention and control to stop transmission of resistant strains", "Adding an antifungal to all antibiotic regimens", "Restricting microbiology testing to reduce the number of resistant isolates reported"]', 2, 2, '## Resistance has two engines, and both must be stopped

| Engine | What drives it | What stops it |
|---|---|---|
| **Selection** | antibiotic exposure selects resistant organisms | stewardship: right drug, right dose, right duration, de-escalation |
| **Transmission** | resistant strains spread between patients on hands and equipment | infection prevention and control |

Stewardship alone cannot help if a resistant clone is being passed from bed to bed, and infection control alone cannot help if every patient is receiving a carbapenem. Both are necessary.

```flow
Broad antibiotic use
-> selects ESBL and carbapenemase producers
-> poor hand hygiene and shared equipment
-> clone spreads through the ward
-> next patient is colonised, then infected
=> break BOTH loops
```

## What a stewardship programme contains

| Element |
|---|
| A multidisciplinary team with a named lead, and authority |
| A hospital antibiotic policy based on local susceptibility data |
| Restriction or pre-authorisation of reserve agents, especially carbapenems and colistin |
| Prospective audit with feedback to prescribers |
| De-escalation to a narrow agent once cultures return |
| Duration limits and automatic stop dates |
| Intravenous to oral switch |
| Surgical prophylaxis: single dose, correctly timed, not continued after operation |
| Monitoring of consumption (defined daily doses) and of resistance |

## The AWaRe classification, which guides choice

| Group | Meaning |
|---|---|
| **A**ccess | first and second choice agents for common infections; should be the bulk of use |
| **Wa**tch | higher resistance potential; use with stewardship oversight |
| **Re**serve | last resort, for confirmed multidrug-resistant infection only |

WHO''s target is that at least 60% of national antibiotic consumption should come from the Access group.

> Key point: the single greatest driver of hospital carbapenem resistance is carbapenem use. Each escalation of empirical therapy buys short-term reassurance at the cost of the next patient''s options, and the pipeline of new agents is too thin to escape this by innovation alone.

## Why infection control is the other half

| Measure | Effect |
|---|---|
| Hand hygiene at the five moments | interrupts the main route |
| Contact precautions for known carriers | limits spread |
| Cohorting and dedicated staff during outbreaks | limits spread |
| Environmental cleaning and equipment decontamination | reduces reservoirs |
| Device bundles: lines, catheters, ventilators | fewer infections, so less antibiotic |
| Screening on admission in high-risk units | identifies carriers before they seed the ward |', '{"0": "Escalating everyone to the broadest agent guarantees that resistance to that agent follows, and it is how carbapenem resistance reached 30% in the first place. It also exposes patients to the toxicity of agents such as colistin unnecessarily.\n\n**Would be correct if** an individual patient had septic shock with a known high likelihood of a resistant organism, where broad empirical cover is appropriate **followed by de-escalation** once cultures return.", "1": "Antibiotic cycling or rotation has been studied and the evidence is weak and inconsistent. Monthly hospital-wide rotation is impractical, ignores individual patients'' needs, and may simply cycle the resistance determinants rather than remove them, since resistance genes travel together on plasmids.\n\n**Would be correct if** nothing in current guidance; mixing strategies at the level of individual prescriptions have more theoretical support than scheduled rotation, but neither replaces stewardship.", "3": "Adding an antifungal prophylactically to all antibiotic regimens exposes patients to toxicity and cost and selects for azole-resistant *Candida*, including *Candida auris*, which is now a serious hospital pathogen in South Asia.\n\n**Would be correct if** a specific patient had documented or strongly suspected invasive fungal infection, where targeted antifungal therapy is indicated.", "4": "Reducing testing hides the problem rather than solving it, and it removes the information needed to treat patients correctly and to construct an antibiotic policy. Surveillance data are the instrument panel; switching it off does not change the altitude.\n\n**Would be correct if** nothing: this would be a serious breach of professional and public health duty."}'),
  ('CMD-0094', 'Community Medicine', 'Communicable diseases', 'Hospital-acquired infection', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which is the single commonest health care associated infection in hospitals overall, and what is the most effective measure against it?', '["Catheter-associated urinary tract infection; avoiding unnecessary catheterisation and removing the catheter as early as possible", "Surgical site infection; prolonged postoperative antibiotics", "Ventilator-associated pneumonia; routine tracheal suctioning every hour", "Bloodstream infection; weekly replacement of all peripheral cannulae", "Clostridioides difficile colitis; alcohol hand rub after every patient contact"]', 0, 0, '## The commonest, and why

Urinary catheters are inserted in a large proportion of inpatients, often without a clear indication, and the risk of bacteriuria rises by roughly 3 to 7% for every day the catheter remains. Multiply a high-volume device by a daily risk and catheter-associated urinary tract infection becomes the most frequent health care associated infection in most surveys.

| Infection | Approximate share |
|---|---|
| Urinary tract, mostly catheter related | largest in most general hospital surveys |
| Surgical site | second, and the largest in surgical units |
| Pneumonia, including ventilator associated | third, but the most lethal |
| Bloodstream, including line related | fourth, and the most lethal per episode |

```flow
Catheter inserted
-> biofilm forms on the catheter surface within days
-> organisms ascend
-> bacteriuria
-> some progress to symptomatic infection, bacteraemia
=> the only reliable prevention is NOT HAVING A CATHETER
```

| Measure | Evidence |
|---|---|
| Avoid insertion unless indicated | strongest |
| **Remove as soon as possible**, with daily review or automatic stop orders | strongest |
| Aseptic insertion, closed drainage, bag below bladder level | established |
| Intermittent or condom catheterisation as alternatives | useful |
| Antibiotic prophylaxis while catheterised | **not** recommended: selects resistance |
| Routine catheter change, bladder irrigation, antiseptic instillation | no benefit |

> Key point: asymptomatic bacteriuria in a catheterised patient is **not** treated, with the exceptions of pregnancy and before urological procedures. Treating it selects resistant organisms and does not prevent symptomatic infection. Culturing urine from a catheterised patient without symptoms is therefore usually the start of a mistake.

## The appropriate indications for a urinary catheter

| Indication |
|---|
| Acute retention or obstruction |
| Accurate measurement of output in the critically ill |
| Selected perioperative use, removed promptly afterwards |
| Prolonged immobilisation with an unstable spine or pelvis |
| Management of sacral or perineal wounds in the incontinent |
| Comfort in end-of-life care |

Patient or staff convenience, and incontinence without wound breakdown, are not indications, and they account for a large share of the catheters in place on any given day.

## The common pathogens

*Escherichia coli*, *Klebsiella*, *Proteus*, *Enterococcus*, *Pseudomonas* and *Candida*, with a resistance profile that reflects local hospital flora rather than community organisms.', '{"1": "Surgical site infection is the commonest in surgical units, so the choice is not foolish. But prolonged postoperative antibiotics do **not** reduce it: prophylaxis works when given as a single dose within 60 minutes of incision, and continuing it after operation adds resistance and *C. difficile* risk with no benefit.\n\n**Would be correct if** the question asked about the commonest infection on a surgical ward, and the measure named were correct timing of single-dose prophylaxis, normothermia, glycaemic control and appropriate hair removal.", "2": "Ventilator-associated pneumonia carries the highest mortality of the common hospital infections, but it is less frequent overall because far fewer patients are ventilated. Routine hourly suctioning is not a preventive measure and causes mucosal trauma; the bundle is head elevation, sedation interruption with daily extubation assessment, oral care and ulcer and thrombosis prophylaxis.\n\n**Would be correct if** the question asked which health care associated infection has the highest attributable mortality.", "3": "Bloodstream infection is the most dangerous per episode but not the most frequent. Routine weekly replacement of peripheral cannulae has been superseded by replacement on clinical indication, which is as safe and causes fewer insertions.\n\n**Would be correct if** the question asked which infection carries the greatest cost and mortality per episode.", "4": "*Clostridioides difficile* is an important hospital infection and is rising with antibiotic use, but it is not the commonest. The measure quoted is also wrong in a crucial detail: alcohol does **not** kill *C. difficile* spores, so soap and water handwashing is required.\n\n**Would be correct if** the question asked why soap and water must replace alcohol rub during a *C. difficile* outbreak."}'),
  ('CMD-0095', 'Community Medicine', 'Communicable diseases', 'International health regulations and emerging infections', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Under the International Health Regulations (2005), what must a State Party do when it identifies an event that may constitute a public health emergency of international concern?', '["Close its borders immediately and suspend all international flights", "Wait for laboratory confirmation and publish the findings in a journal before informing WHO", "Notify only if the disease is one of the three diseases listed in the older regulations", "Assess the event and notify WHO within 24 hours of assessment, then continue to report ongoing public health information", "Report to neighbouring countries only, since WHO has no role in national surveillance"]', 3, 3, '## The notification obligation

| Requirement | Detail |
|---|---|
| Assess events within the national surveillance system | using the IHR decision instrument |
| **Notify WHO within 24 hours of assessment** | through the National IHR Focal Point |
| Continue reporting | case definitions, laboratory results, numbers, source, measures taken |
| Maintain core capacities | surveillance, response, laboratory, points of entry, risk communication |
| Respond to WHO requests for verification | including of unofficial reports |

```flow
Unusual event detected
-> assess with the decision instrument
   (serious public health impact? unusual or unexpected?
    risk of international spread? risk of travel/trade restriction?)
-> two or more answers yes -> NOTIFY WHO within 24 hours
-> WHO may convene an Emergency Committee
-> Director-General may declare a PHEIC
-> temporary recommendations issued
```

> Key point: the 2005 revision replaced the old list of three notifiable diseases (cholera, plague, yellow fever) with an **all-hazards** approach based on event characteristics, so a novel pathogen is covered without needing to be named in advance. That change was a direct lesson of the SARS outbreak of 2003, during which delayed reporting allowed international spread.

## Diseases always notifiable, whatever the circumstances

| Disease |
|---|
| Smallpox |
| Poliomyelitis due to wild-type poliovirus |
| Human influenza caused by a new subtype |
| Severe acute respiratory syndrome (SARS) |

## What a PHEIC declaration does and does not do

A declaration allows WHO to issue temporary recommendations on travel, trade, screening and other measures. It carries no enforcement power. Measures must be based on scientific evidence and must not be more restrictive of international traffic than reasonably available alternatives, which is why blanket border closures and flight bans are generally discouraged: they rarely prevent importation for long, they impede the movement of responders and supplies, and they create a strong incentive for countries to delay reporting.

| PHEIC declarations | Year |
|---|---|
| H1N1 influenza | 2009 |
| Wild poliovirus | 2014, still in force |
| Ebola, West Africa | 2014 |
| Zika | 2016 |
| Ebola, Democratic Republic of the Congo | 2019 |
| COVID-19 | 2020 |
| Mpox | 2022, and again 2024 |

Pakistan''s continuing status under the polio PHEIC is the reason polio vaccination is required for international travellers leaving the country, with documentation in the international certificate of vaccination.', '{"0": "Border closures and flight bans are precisely what the Regulations are designed to make unnecessary, because the fear of them is what deters countries from reporting. Measures must be proportionate, evidence based and no more restrictive than the alternatives.\n\n**Would be correct if** nothing: the Regulations constrain rather than require such measures.", "1": "Waiting for confirmation and publication defeats the purpose, which is speed. The obligation is to notify on assessment, before certainty, exactly as with domestic notification of suspected cholera or measles.\n\n**Would be correct if** nothing: delay of this kind was the failure that prompted the 2005 revision.", "2": "The three-disease list belongs to the pre-2005 Regulations. The 2005 version is deliberately all-hazards, covering biological, chemical and radiological events and novel pathogens not yet described.\n\n**Would be correct if** the question concerned the International Health Regulations of 1969 as amended, which were limited to cholera, plague and yellow fever.", "4": "Informing neighbours is sensible and often required bilaterally, but the formal obligation runs to WHO through the National IHR Focal Point, and WHO has an explicit verification role, including the power to act on unofficial reports.\n\n**Would be correct if** nothing: the Regulations establish a direct State-to-WHO channel."}'),
  ('CMD-0096', 'Community Medicine', 'Non-communicable diseases', 'Hypertension at population level', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A national survey finds mean systolic blood pressure of 128 mmHg in adults, with 28% above 140 mmHg. Which population-level measure would produce the greatest reduction in stroke and ischaemic heart disease burden?', '["Reducing population salt intake through food reformulation and labelling, since a small downward shift in the whole blood pressure distribution prevents more events than treating the hypertensive minority", "Screening all adults annually and treating only those above 160/100 mmHg", "Providing free antihypertensive drugs to those already diagnosed, with no other measure", "Advising all adults to have their blood pressure checked at a pharmacy", "Building more coronary care units to treat events when they occur"]', 0, 0, '## The prevention paradox applied to blood pressure

Blood pressure is continuously distributed, and cardiovascular risk rises continuously with it, with no threshold. Most strokes and infarcts therefore occur in people whose blood pressure is only moderately raised, simply because there are so many of them.

| | Number of people | Risk each | Total events |
|---|---|---|---|
| Severe hypertension | few | high | modest share |
| Mild to moderate elevation and high-normal | **very many** | modest | **most events** |

```flow
Shift the whole distribution down by 2-3 mmHg
-> a tiny benefit to each individual
-> but applied to tens of millions
-> thousands of strokes and infarcts prevented
-> more than treating the hypertensive tail alone
```

A 2 to 3 mmHg fall in population mean systolic pressure, achievable by salt reduction, produces a larger absolute reduction in cardiovascular events than treating everyone above 140 mmHg, and it costs a fraction as much.

## Why salt specifically

| Fact |
|---|
| WHO recommends under 5 g of salt (2 g sodium) daily |
| Actual intake in South Asia is typically 9-12 g |
| Most intake is from processed and restaurant food plus salt added in cooking, not from the table |
| A 1 g reduction in daily salt lowers systolic pressure by roughly 1-2 mmHg |
| Reduction also lowers gastric cancer risk and reduces fluid retention in heart failure and renal disease |

Reformulation works because it requires nothing of the consumer: the salt simply is not in the bread, biscuits and snacks. Gradual, staged reduction across a product category is not detected by the palate, and the taste threshold itself adjusts within weeks.

> Key point: population and high-risk strategies are complementary. The district still needs to detect and treat hypertension, because an individual with a pressure of 180/110 needs drugs, not labelling policy. The question asks which produces the greatest population benefit.

## The WHO best buys for cardiovascular disease

| Measure |
|---|
| Salt reduction: reformulation, labelling, public awareness, procurement standards |
| Tobacco control through taxation and MPOWER |
| Elimination of industrially produced trans fats |
| Drug therapy and counselling for those at high total cardiovascular risk |
| Treatment of acute myocardial infarction with aspirin |

Note the fourth: treatment is targeted by **total cardiovascular risk**, assessed with charts combining age, sex, smoking, diabetes and blood pressure, rather than by blood pressure alone. This directs scarce drugs to those who benefit most.', '{"1": "A threshold of 160/100 leaves the large group between 140 and 160 untreated, which is where much of the attributable burden lies, and annual screening of all adults is expensive relative to its yield. Treatment thresholds should also take account of total cardiovascular risk, not pressure alone.\n\n**Would be correct if** resources were so constrained that only the highest-risk individuals could be treated, which is a rationing decision rather than an optimal strategy.", "2": "Free drugs for the diagnosed is valuable and removes a real barrier, since medication cost is a major cause of non-adherence. But it reaches only those already diagnosed, a minority, and does nothing about incidence.\n\n**Would be correct if** the question asked how to improve control among people already known to have hypertension.", "3": "Opportunistic checking finds cases, which is useful, but advice to seek a check depends on the individual acting, and uptake is lowest among those at highest risk. It is a detection measure, not a prevention measure.\n\n**Would be correct if** the aim were to raise the proportion of hypertensives who are aware of their diagnosis, which is the first of the cascade gaps.", "4": "Coronary care units save lives once an infarct has occurred, and they are needed. But they are tertiary care: they treat the event rather than prevent it, and they are among the most expensive things a health system can build.\n\n**Would be correct if** the question asked how to reduce case fatality from acute myocardial infarction."}'),
  ('CMD-0097', 'Community Medicine', 'Non-communicable diseases', 'Mental health in the community', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district has one psychiatrist for 1.2 million people. Depression and anxiety are common. Which strategy is most appropriate for closing the treatment gap?', '["Building a large psychiatric hospital in the district headquarters", "Referring all cases to the provincial psychiatric facility", "Integrating mental health into primary care, with training and supervision of general health workers using a structured package such as mhGAP", "Training more psychiatrists and waiting until enough are available", "Restricting treatment to severe psychosis, since common disorders resolve without intervention"]', 2, 2, '## The treatment gap and how to close it

In low- and middle-income countries, 75 to 90% of people with mental disorders receive no treatment. The gap cannot be closed by specialists, because the arithmetic does not work: one psychiatrist for 1.2 million people could not see even the severe cases, let alone the common ones.

```flow
Depression and anxiety: very common, present in primary care already
-> often as somatic complaints: pain, fatigue, palpitations, "gas"
-> train the primary care worker to recognise and treat
-> supervise, with a referral pathway for complex cases
=> coverage rises from a few per cent to a large fraction
```

| Level | Who | What |
|---|---|---|
| Self and family care | the person, family | information, support |
| Community | lady health workers, teachers, community groups | detection, support, referral, stigma reduction |
| **Primary care** | medical officers, nurses | **diagnosis and treatment of common disorders, follow-up** |
| District hospital | medical officer with mental health training | moderate and complex cases, inpatient when needed |
| Specialist | psychiatrist, psychologist | severe and treatment-resistant cases, supervision, training |

This is the WHO service organisation pyramid: most need is met at the base, and the specialist''s most valuable function becomes **training and supervising** rather than seeing every patient.

> Key point: the mhGAP intervention guide exists exactly for this: a structured, algorithmic package allowing a non-specialist to assess and manage depression, psychosis, epilepsy, child and adolescent disorders, dementia, substance use and self-harm. Task sharing with supervision, not task dumping, is what makes it work.

## Why integration rather than a hospital

| Large psychiatric hospital | Primary care integration |
|---|---|
| Serves few, those who can travel | serves many, locally |
| Concentrates stigma; institutional care | care within the community |
| Expensive per patient | low marginal cost |
| Separates mental from physical health | treats the whole person, and comorbidity is the rule |
| Historical trend is deinstitutionalisation | current global policy |

## What must accompany integration

| Requirement |
|---|
| Essential psychotropic medicines available at primary level: an antidepressant, an antipsychotic, an anticonvulsant, an anxiolytic |
| Training with ongoing supervision, not a single workshop |
| Protected consultation time, since mental health assessment cannot be done in two minutes |
| A working referral pathway in both directions |
| Attention to stigma, among staff as well as the public |
| Suicide prevention: means restriction, especially of pesticides, which is among the most effective population measures |', '{"0": "Large institutions concentrate the few most severe cases at high cost, serve those who can travel, and have been progressively closed worldwide because of poor outcomes, institutionalisation and human rights abuses.\n\n**Would be correct if** nothing in current policy; a small acute inpatient unit attached to a general hospital is the modern alternative when beds are needed.", "1": "Referring everyone to a provincial facility is what already happens by default, and it produces the treatment gap: distance, cost, time off work and stigma mean most people never go. The specialist service is also instantly overwhelmed.\n\n**Would be correct if** the case were genuinely complex or treatment resistant, where specialist referral is appropriate.", "3": "Training psychiatrists takes a decade and they concentrate in cities and in private practice. Waiting means a generation goes untreated, and even at best the numbers could never meet population need.\n\n**Would be correct if** the question asked about long-term workforce development, which remains necessary alongside, not instead of, integration.", "4": "Severe psychosis certainly needs treatment, but depression and anxiety are the largest contributors to the mental health burden in disability-adjusted life years, and depression in particular carries suicide risk and impairs the management of every coexisting physical illness. Many episodes do not resolve, and those that do often recur.\n\n**Would be correct if** nothing: the evidence for treating common mental disorders is strong, and they are cost-effective to treat."}'),
  ('CMD-0098', 'Community Medicine', 'Non-communicable diseases', 'Elderly care and disability', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Pakistan''s population is ageing slowly but the absolute number of people over 60 is rising steeply. Which approach to older people''s health is recommended, and what concept underlies it?', '["A functional-ability approach focused on maintaining intrinsic capacity and independence, rather than a disease-by-disease approach", "Screening all people over 60 for every chronic disease annually", "Institutional care in purpose-built homes for all dependent older people", "Concentrating resources on acute hospital care, since older people are frequently admitted", "Treating each diagnosed condition to target with maximum therapy, irrespective of frailty"]', 0, 0, '## Healthy ageing: the functional-ability framework

WHO defines healthy ageing as developing and maintaining the **functional ability** that enables wellbeing in older age. Functional ability has two sources:

| Component | Meaning |
|---|---|
| Intrinsic capacity | the person''s physical and mental capacities: mobility, cognition, vitality, sensory function, psychological state |
| Environment | home, services, transport, social support, attitudes, policy |

Functional ability is the interaction of the two. A person with limited mobility is independent in a house with a ramp and dependent in one with stairs, which is why the environment is half the framework rather than an afterthought.

```flow
Assess the five domains of intrinsic capacity
-> mobility, cognition, nutrition/vitality, vision and hearing, mood
-> detect decline early
-> intervene: exercise, nutrition, spectacles, hearing aids,
   medication review, social connection
-> adapt the environment
=> functional ability maintained
```

> Key point: a disease-by-disease approach produces a patient with eight diagnoses, twelve medicines, and no one attending to whether they can get to the toilet. The functional approach asks what the person can do and what would help them keep doing it, which is what matters to the person themselves.

## Why multimorbidity changes the clinical logic

| Issue | Consequence |
|---|---|
| Multimorbidity is the norm after 65 | single-disease guidelines conflict with each other |
| Polypharmacy | interactions, falls, confusion, poor adherence; deprescribing becomes a positive intervention |
| Altered pharmacokinetics | reduced renal clearance, altered distribution, greater sensitivity |
| Atypical presentation | infection presenting as confusion or a fall, not fever |
| Frailty | the same treatment carries greater risk and less benefit |
| Time to benefit | a preventive drug whose benefit accrues over ten years may be inappropriate in someone with a shorter prognosis |

## The geriatric giants, and why they matter more than diagnoses

| Giant |
|---|
| Immobility |
| Instability and falls |
| Incontinence |
| Impaired intellect and memory |

Each is a final common pathway of many diseases, each is a strong predictor of dependence and death, and each is often reversible in part. Falls in particular are worth targeting: strength and balance exercise, medication review, vision correction and home hazard removal all reduce them.

## Community-level measures

Age-friendly environments, community-based rehabilitation, support and training for family carers, social protection and pensions, and prevention of elder abuse. In Pakistan, where most older people live with family, supporting the family carer is often the highest-yield intervention available.', '{"1": "Blanket annual screening for every chronic disease generates false positives, overdiagnosis and cascades of investigation, and it consumes the consultation time that a functional assessment would use better. Screening in older age should be selective and informed by life expectancy and the person''s goals.\n\n**Would be correct if** specific screening were targeted and likely to change management, such as assessment for falls risk, hearing, vision, cognition and depression.", "2": "Institutional care for all dependent older people is unaffordable, culturally inappropriate in a setting where family care is the norm, and associated with worse outcomes than supported living at home. Residential care has a place for those with no family support or very high needs.\n\n**Would be correct if** the question concerned the small minority with severe dependence and no available carer.", "3": "Older people are indeed frequently admitted, and acute services must be able to care for them well. But hospital is also where older people lose function fastest, through immobility, delirium and deconditioning, so an approach built on admission is both expensive and harmful.\n\n**Would be correct if** the question asked how to improve outcomes for older inpatients, where comprehensive geriatric assessment and early mobilisation are the answer.", "4": "Treating every condition to guideline target regardless of frailty causes harm: intensive glycaemic control raises hypoglycaemia and falls, aggressive blood pressure lowering causes postural hypotension, and the burden of pills reduces adherence to the ones that matter. Targets should be individualised.\n\n**Would be correct if** the patient were robust with a long life expectancy, where guideline targets derived from trials of younger populations are more likely to apply."}'),
  ('CMD-0099', 'Community Medicine', 'Non-communicable diseases', 'Cancer epidemiology and prevention', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which cancer is the commonest in Pakistani women, and which single primary preventive measure would have the greatest effect on cancer incidence in Pakistani men?', '["Cervical cancer in women; alcohol restriction in men", "Oral cancer in women; vaccination against hepatitis B in men", "Lung cancer in women; reduction of occupational asbestos exposure in men", "Thyroid cancer in women; reduction of radiation exposure in men", "Breast cancer in women; tobacco control, including smokeless tobacco and areca nut, in men"]', 0, 4, '## The commonest cancers

| Pakistani women | Pakistani men |
|---|---|
| **Breast** (by a wide margin, with a high proportion presenting late) | oral cavity and lip, lung, prostate, colorectal, oesophagus, liver |
| Cervix, ovary, oral cavity, colorectal also prominent | - |

Breast cancer in Pakistan has a notably high incidence for the region, with late presentation driven by low awareness, stigma, reluctance to be examined and cost.

## Why tobacco for men

Tobacco in all its forms is the largest single preventable cause of cancer. In Pakistan the pattern includes both smoking and a heavy burden of **smokeless** products, which bear directly on the oral cancers that are so prominent.

| Product | Associated cancers |
|---|---|
| Cigarettes, biri, hookah | lung, larynx, oesophagus, bladder, pancreas, kidney |
| Naswar (snuff) | oral cavity, oesophagus |
| Gutka, paan with areca nut | oral cavity, oral submucous fibrosis, pharynx |
| Areca nut alone | oral cavity: a group 1 carcinogen in its own right |

```flow
Tobacco and areca nut
-> nitrosamines, reactive oxygen species, chronic irritation
-> oral submucous fibrosis, leukoplakia (premalignant)
-> squamous cell carcinoma
=> taxation, ban on sale to minors, marketing restriction,
   graphic warnings, cessation support, oral screening
```

> Key point: oral cancer is almost uniquely suited to prevention and early detection, because the premalignant lesions, leukoplakia, erythroplakia and submucous fibrosis, are visible to any examining clinician or dentist, and the causal exposures are behavioural and taxable.

## The preventable causes of cancer, with their interventions

| Cause | Prevention |
|---|---|
| Tobacco and areca nut | taxation, regulation, cessation |
| Hepatitis B and C | HBV vaccination at birth, injection safety, HCV treatment |
| Human papillomavirus | HPV vaccination, cervical screening |
| *Helicobacter pylori* | eradication in selected settings; salt reduction |
| Obesity and inactivity | population measures on diet and activity |
| Occupational carcinogens | asbestos ban, substitution, engineering control |
| Radiation, including radon and medical imaging | justification and optimisation |
| Household air pollution | clean cooking fuel |

## Early detection where screening is feasible

| Cancer | Approach appropriate to resource level |
|---|---|
| Breast | clinical breast examination and awareness; mammography where resources allow |
| Cervix | HPV testing or VIA with same-day treatment |
| Oral | visual examination by any trained health worker |
| Colorectal | faecal occult blood or immunochemical testing where colonoscopy capacity exists |

Note that breast self-examination has not been shown to reduce mortality, although breast awareness and prompt presentation do matter; the main determinant of breast cancer survival in Pakistan is **stage at presentation**, so reducing delay is the highest-yield intervention available.', '{"0": "Cervical cancer is a major cause of cancer death in Pakistani women and deserves far more attention than it receives, but breast cancer is commoner. Alcohol is a genuine carcinogen, causing cancers of the mouth, pharynx, oesophagus, liver, colorectum and breast, but consumption in Pakistan is low, so restricting it would have little population effect.\n\n**Would be correct if** the population were one with high alcohol consumption and an established cervical screening deficit as the dominant pattern.", "1": "Oral cancer is prominent in Pakistani women too, because of naswar and paan use, so it is not an unreasonable choice, but breast cancer is commoner. Hepatitis B vaccination is genuinely important and prevents hepatocellular carcinoma, but its effect on total cancer incidence in men is smaller than that of tobacco control.\n\n**Would be correct if** the question asked which vaccine prevents liver cancer, where hepatitis B is the answer.", "2": "Lung cancer is common in Pakistani men but not the commonest cancer in women, among whom smoking prevalence is lower. Occupational asbestos exposure is a real and under-regulated hazard causing mesothelioma and lung cancer, but it affects a far smaller number than tobacco.\n\n**Would be correct if** the question concerned the dominant occupational cause of thoracic malignancy.", "3": "Thyroid cancer incidence has risen in many countries, largely through detection of small papillary cancers by imaging, which is a problem of overdiagnosis rather than a leading cause of death. Radiation protection matters but affects a small share of cancer incidence.\n\n**Would be correct if** the question concerned a population with a history of substantial childhood radiation exposure, such as after a nuclear accident."}'),
  ('CMD-0100', 'Community Medicine', 'Non-communicable diseases', 'Rehabilitation and disability', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district wants to improve services for people with disability. Which model should guide the service, and what does it imply about where the problem lies?', '["The medical model, in which disability is a property of the individual to be cured", "The biopsychosocial model of the International Classification of Functioning, in which disability arises from the interaction between a health condition and environmental and personal barriers", "The charity model, in which disabled people are recipients of goodwill", "The economic model, in which disability is measured only by loss of earning capacity", "The moral model, in which disability reflects individual or family misfortune"]', 1, 1, '## The ICF framework

The International Classification of Functioning, Disability and Health describes functioning in three interacting domains, affected by a health condition and by two sets of contextual factors.

| Domain | Meaning | Example: a man after a stroke |
|---|---|---|
| Impairment | problem in body function or structure | left hemiparesis |
| Activity limitation | difficulty executing a task | cannot climb stairs |
| Participation restriction | problem in a life situation | cannot return to his job or attend the mosque |

| Contextual factor | Example |
|---|---|
| Environmental | ramps, accessible transport, employer attitudes, availability of a wheelchair, law |
| Personal | age, education, coping style, other conditions |

```flow
Health condition (stroke)
-> impairment (hemiparesis)
-> activity limitation (mobility)
-> participation restriction (work, worship, family role)
   ^                                  ^
   |                                  |
environment can WORSEN or RELIEVE at every step
```

**The crucial implication**: disability is not located solely in the person. A wheelchair user in a building with a ramp has an impairment but little activity limitation and no participation restriction. Change the building and you have reduced disability without touching the person''s body.

> Key point: this reframes the intervention list. Alongside medical and rehabilitative treatment sit accessible buildings and transport, assistive devices, inclusive education, employment law and anti-discrimination measures, and the attitudes of health workers themselves. The UN Convention on the Rights of Persons with Disabilities is built on this model.

## The service response at district level

| Level | Service |
|---|---|
| Prevention | immunisation (polio, measles, rubella), antenatal and perinatal care, injury prevention, iodine and folic acid, control of diabetes and hypertension, prevention of blindness and deafness |
| Early detection | newborn screening, developmental monitoring, vision and hearing screening at school |
| Medical rehabilitation | physiotherapy, occupational therapy, speech therapy, orthotics, prosthetics, surgery |
| Assistive technology | spectacles, hearing aids, wheelchairs, walking aids, which are often the single most transformative intervention |
| Community-based rehabilitation | training families, local workers, inclusive schooling, livelihood support |
| Social | disability certification, allowances, accessible public space, legal protection |

## The commonest causes of avoidable disability in Pakistan

| Cause |
|---|
| Uncorrected refractive error and cataract: blindness, very cheaply reversible |
| Otitis media and untreated hearing loss |
| Road traffic injury |
| Perinatal asphyxia and preterm complications |
| Poliomyelitis, now residual but historically large |
| Stroke and diabetic complications, including amputation and retinopathy |
| Untreated mental illness and epilepsy |

Note how many are correctable or preventable with existing, inexpensive means. A pair of spectacles or a cataract operation removes disability outright, which makes assistive technology and simple surgery among the most cost-effective of all health interventions.', '{"0": "The medical model locates the problem entirely within the person and defines success as cure. It accounts for the historical neglect of accessibility, employment and inclusion, and it leaves no response at all for impairments that cannot be cured.\n\n**Would be correct if** the question concerned the clinical treatment of a specific impairment, where medical and surgical intervention is of course appropriate as one component.", "2": "The charity model casts disabled people as objects of pity dependent on goodwill rather than as citizens with rights. It produces services that are discretionary, fragmented and undignified, and it is explicitly rejected by the disability rights movement and by the UN Convention.\n\n**Would be correct if** nothing: charitable funding may support services, but it is not a model to guide them.", "3": "Economic loss is one real consequence of disability, and productivity arguments are sometimes used to advocate for services. But defining disability by earning capacity excludes children, older people and those not in paid work, and it reduces a person to their output.\n\n**Would be correct if** the question concerned the economic cost of disability to households and to the national economy.", "4": "The moral model, attributing disability to fate, sin or family misfortune, underlies much of the stigma and concealment that keep disabled children out of school and out of health services. Confronting it is part of the work, not a basis for designing services.\n\n**Would be correct if** the question asked which belief most contributes to stigma and to the concealment of disability within families."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0081' AND 'CMD-0100';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
