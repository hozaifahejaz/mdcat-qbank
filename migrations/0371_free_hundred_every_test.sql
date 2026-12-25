-- The free plan promises 100 questions in every test, but the free set gave NUMS 70, FSc part 1 57, FSc part 2 51 and
-- AKU 92 (MDCAT had 101). These 94 questions bring NUMS, FSc part 1 and FSc part 2 to 100 each. They come from chapters
-- outside the MDCAT bank, so MDCAT stays at 101. No NUMS question sits outside both MDCAT and AKU, so AKU rises to 130.
-- Questions are spread evenly through each chapter. Past-paper questions stay out of the free set.
UPDATE questions SET free = 1 WHERE paper IS NULL AND id IN (
  -- NUMS (also FSc part 1 and AKU): Biology chapters NUMS keeps but MDCAT dropped (26)
  'BIO-0778', 'BIO-0783', 'BIO-0788', 'BIO-0794', 'BIO-0799', 'BIO-0804', 'BIO-0809', 'BIO-0712',
  'BIO-0716', 'BIO-0720', 'BIO-0725', 'BIO-0729', 'BIO-0733', 'BIO-0737', 'BIO-1058', 'BIO-1068',
  'BIO-1078', 'BIO-1088', 'BIO-1098', 'BIO-6033', 'BIO-1199', 'BIO-1219', 'BIO-1224', 'BIO-1230',
  'BIO-1235', 'BIO-7194',
  -- NUMS and AKU: s-block elements (2)
  'CHE-6121', 'CHE-6122',
  -- NUMS, FSc part 2 and AKU: modern and nuclear physics (2)
  'PHY-7002', 'PHY-7008',
  -- FSc part 1 only: gravitational waves (17)
  'PHY-0862', 'PHY-0863', 'PHY-0864', 'PHY-0865', 'PHY-0867', 'PHY-0868', 'PHY-0869', 'PHY-0870',
  'PHY-0871', 'PHY-0872', 'PHY-0873', 'PHY-0874', 'PHY-0875', 'PHY-0877', 'PHY-0878', 'PHY-0879',
  'PHY-0880',
  -- FSc part 2 and AKU: Chemistry, which had 8 free questions in FSc part 2 (8)
  'CHE-1219', 'CHE-1235', 'CHE-1068', 'CHE-1082', 'CHE-2214', 'CHE-2217', 'CHE-1097', 'CHE-1126',
  -- FSc part 2 only: Biology and Physics chapters outside MDCAT (39)
  'BIO-0534', 'BIO-0540', 'BIO-0547', 'BIO-0554', 'BIO-0560', 'BIO-0567', 'BIO-5272', 'BIO-5279',
  'BIO-5286', 'BIO-5292', 'BIO-0572', 'BIO-0576', 'BIO-0580', 'BIO-0585', 'BIO-0589', 'BIO-0593',
  'BIO-5299', 'BIO-5304', 'BIO-5308', 'BIO-5312', 'PHY-0342', 'PHY-0348', 'PHY-0354', 'PHY-0360',
  'PHY-0366', 'PHY-0372', 'PHY-0378', 'PHY-0384', 'PHY-0390', 'PHY-1638', 'PHY-0396', 'PHY-0402',
  'PHY-0409', 'PHY-0415', 'PHY-0422', 'PHY-0428', 'PHY-0434', 'PHY-0441', 'PHY-1642'
);
