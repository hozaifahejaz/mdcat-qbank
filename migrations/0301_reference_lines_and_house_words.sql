-- House style in what students read under an explanation and in a few explanations.
-- The Reference line says "MDCAT", never "PMDC MDCAT" (2,069 questions), and loses the writers' "Difficult set;"
-- note (200 Physics questions from PHY-7101). "practice" everywhere, and no "AI" wording in CHE-0990.
UPDATE questions SET source = replace(source, 'PMDC MDCAT', 'MDCAT') WHERE source LIKE '%PMDC MDCAT%';
UPDATE questions SET source = trim(substr(source, length('Difficult set;') + 1)) WHERE source LIKE 'Difficult set;%';
UPDATE questions SET why = replace(why, 'showing how much faster AI can search than laboratory testing', 'showing how much faster a computer search is than laboratory testing') WHERE id = 'CHE-0990';
UPDATE questions SET why = replace(why, 'fitness to practise', 'fitness to practice') WHERE id = 'BEH-0049';
UPDATE questions SET wrong = replace(wrong, 'Tonsillectomy is practised in Japan', 'Tonsillectomy is done in Japan') WHERE id = 'MED-0069';
