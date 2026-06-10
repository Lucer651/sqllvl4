-- 1.1
SELECT naam, fifa_ranking FROM landen WHERE groep = 'F'
ORDER BY fifa_ranking ASC;
-- 1.2
SELECT naam, groep FROM landen WHERE continent_id = 1;
-- 1.3
SELECT COUNT(*) AS aantal_stadions FROM stadions WHERE land = 'VS'; SELECT naam, capaciteit FROM stadions WHERE land = 'VS' ORDER BY capaciteit DESC;
-- 1.4
SELECT naam, club, leeftijd FROM spelers WHERE positie = 'Aanvaller' ORDER BY naam ASC;
-- 1.5
SELECT naam, fifa_ranking FROM landen ORDER BY fifa_ranking ASC LIMIT 1; 
-- 2.1
SELECT thuis_land_id, uit_land_id, speeldatum, stadion_id
FROM wedstrijden
WHERE thuis_land_id = (SELECT id FROM landen WHERE code = 'NED')
   OR uit_land_id   = (SELECT id FROM landen WHERE code = 'NED')
ORDER BY speeldatum ASC;
-- 2.2
SELECT naam, leeftijd, club FROM spelers WHERE leeftijd > 32 ORDER BY leeftijd DESC; 
-- 2.3
SELECT COUNT(*) AS gespeelde_wedstrijden FROM wedstrijden WHERE doelpunten_thuis IS NOT NULL AND doelpunten_uit IS NOT NULL;
-- 2.4
SELECT naam, club, positie FROM spelers WHERE club LIKE '%City%' OR club LIKE '%United%' OR club LIKE '%Liverpool%' OR club LIKE '%Arsenal%' OR club LIKE '%Chelsea%' OR club LIKE '%Everton%';
-- 2.5
SELECT naam, stad, capaciteit FROM stadions ORDER BY capaciteit DESC LIMIT 5; 
-- 3.1
SELECT t.naam AS thuis_land, u.naam AS uit_land, s.naam AS stadion, w.speeldatum FROM wedstrijden w JOIN landen t ON w.thuis_land_id = t.id JOIN landen u ON w.uit_land_id = u.id JOIN stadions s ON w.stadion_id = s.id ORDER BY w.speeldatum ASC;
-- 3.2
SELECT s.naam AS speler, s.positie, s.leeftijd, l.naam AS land FROM spelers s JOIN landen l ON s.land_id = l.id ORDER BY l.naam ASC, s.positie ASC;
-- 3.3
SELECT landen.naam AS land, continenten.naam AS continent FROM landen JOIN continenten ON landen.continent_id = continenten.id ORDER BY continenten.naam;
-- 3.4
SELECT
    spelers.naam            AS schutter,
    doelpunten.minuut       AS minuut,
    landen.naam             AS land,
    doelpunten.eigen_doelpunt AS eigen_doelpunt
FROM doelpunten
JOIN spelers  ON doelpunten.speler_id = spelers.id
JOIN landen   ON spelers.land_id      = landen.id
ORDER BY doelpunten.minuut;
-- 3.5
SELECT
    thuis.naam          AS thuisland,
    uit.naam            AS uitland,
    wedstrijden.speeldatum  AS datum,
    stadions.naam       AS stadion,
    stadions.stad       AS stad
FROM wedstrijden
JOIN landen  AS thuis   ON wedstrijden.thuis_land_id = thuis.id
JOIN landen  AS uit     ON wedstrijden.uit_land_id   = uit.id
JOIN stadions           ON wedstrijden.stadion_id    = stadions.id
WHERE wedstrijden.groep = 'F'
ORDER BY wedstrijden.speeldatum;
-- 4.1
SELECT
    landen.naam     AS land,
    COUNT(spelers.id) AS aantal_spelers
FROM landen
JOIN spelers ON spelers.land_id = landen.id
GROUP BY landen.id, landen.naam
ORDER BY aantal_spelers DESC;
-- 4.2
SELECT
    positie,
    ROUND(AVG(leeftijd), 1) AS gemiddelde_leeftijd
FROM spelers
GROUP BY positie
ORDER BY gemiddelde_leeftijd DESC;
-- 4.3
SELECT
    landen.naam         AS land,
    COUNT(doelpunten.id) AS totaal_doelpunten
FROM landen
JOIN spelers    ON spelers.land_id     = landen.id
JOIN doelpunten ON doelpunten.speler_id = spelers.id
WHERE doelpunten.eigen_doelpunt = FALSE
GROUP BY landen.id, landen.naam
ORDER BY totaal_doelpunten DESC;
-- 4.4
SELECT
    continenten.naam      AS continent,
    COUNT(landen.id)      AS aantal_landen
FROM continenten
JOIN landen ON landen.continent_id = continenten.id
GROUP BY continenten.id, continenten.naam
ORDER BY aantal_landen DESC;
-- 4.5
SELECT land, AVG(capaciteit) AS gemiddelde_capaciteit FROM stadions GROUP BY land;
