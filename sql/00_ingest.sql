-- Load Table 3 from the MYH Excel file into DuckDB
INSTALL excel;
LOAD excel;

CREATE OR REPLACE TABLE applications AS
SELECT *
FROM read_xlsx(
    'data/resultat_2025.xlsx',
    sheet = 'Tabell 3',
    range = 'A7:AB1191',
    header = true
);