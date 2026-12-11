CREATE TABLE
    IF NOT EXISTS applications_2025 AS
FROM
    read_xlsx (
        'data/resultat-ansokningsomgang-2025.xlsx',
        sheet = 'Tabell 3',
        range = 'A7:AB1191'
    );