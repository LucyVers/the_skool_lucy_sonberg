# The Skool: SQL analysis of MYH decisions 2025

**Author:** Lucy Sonberg

**Created:** 2026-12-13

**Tools:** SQL, DuckDB, Git

This project uses SQL and DuckDB to analyse the Swedish National Agency for Higher Vocational Education's (MYH) decisions on applications to run higher vocational education programs (YH), application round 2025. The goal is to help the education provider The Skool make data-driven decisions about which programs to apply for, where, and how.

An application in this dataset is **an education provider applying to MYH** for permission and funding to run a program, not a student applying to a program.

## Key insights for The Skool

| Insight | Evidence |
|---|---|
| Programs with the word "AI" in the name were almost always rejected | 2 of 48 granted (4 %), compared with 39 % for all applications |
| Data/IT is one of the most applied-for areas but among the hardest to get granted | 220 applications, 31 granted (14 %). Technology and manufacturing: 221 applications, 117 granted (53 %) |
| Security and cloud programs are common among the granted Data/IT programs | Task 1d |
| 13 counties had no granted Data/IT program in 2025 | 9 counties applied without success, 4 had no Data/IT application at all, including Uppsala |
| Mid-sized applications were granted least often | Around 105 requested seats: 32 to 33 % granted. Smallest and largest quarters: 43 % and 48 % |
| The language of the program name does not matter | Swedish/other names 14.7 % granted, English job titles 13.0 % |

The data shows *what* MYH decided, not *why*. The insights above are patterns to investigate further, not proven causes.

## Data and setup

- **Source:** MYH, "Resultat ansökningsomgång 2025" (published 2026-01-13), Excel file in `data/resultat_2025.xlsx`.
- **Table used:** sheet "Tabell 3", 1184 applications and 28 columns. The column headers are on row 7, so the data is read with `range = 'A7:AB1191'`.
- **Decisions:** Avslag (rejected) 721, Beviljad (granted) 462, Återkallad (withdrawn) 1.

**Requirements:**
- DuckDB v2.0.0 (the version used in this project). Install on macOS or Linux with `curl https://install.duckdb.org | sh`
- The DuckDB `excel` extension is installed automatically by `sql/00_ingest.sql`

**Run the project:**

```bash
duckdb the_skool.duckdb < sql/00_ingest.sql
duckdb the_skool.duckdb
```

Then run any query file from the DuckDB prompt, for example:

```sql
.read sql/01_eda/a_applications_per_area.sql
```

**Repository structure:**

```
data/            raw Excel file from MYH
sql/00_ingest.sql        loads Table 3 into the table "applications"
sql/01_eda/              Task 1, one file per question (a to i)
sql/02_decisions/        Task 2, three data-driven questions
images/          screenshots of the results
```

## Task 1: Exploratory data analysis

### a) Applications per education area
Economy, administration and sales (239), Technology and manufacturing (221) and Data/IT (220) received the most applications. Law (4) and Journalism (5) received the fewest. The 14 areas add up to 1184.

![1a](images/1a_applications_per_area.png)

### b) Granted applications per education area
462 applications were granted. Technology and manufacturing had the most (117). Data/IT had 31 granted of 220 applications, about 14 %, compared with 53 % for Technology and manufacturing with almost the same number of applications.

![1b](images/1b_granted_per_area.png)

### c) Rejected applications per education area
721 applications were rejected, and Data/IT had the most rejections of all areas (189). Granted plus rejected equals all applications in every area except Technology and manufacturing (117 + 103 = 220 of 221), which is where the withdrawn application belongs.

![1c](images/1c_rejected_per_area.png)

### d) Granted applications per program name within Data/IT
The 31 granted Data/IT applications are spread over 30 program names. Only "Technical Operations Specialist" was granted twice. Many of the granted programs are within IT security and cloud infrastructure.

![1d](images/1d_granted_data_it_per_name.png)

### e) Rejected applications per program name within Data/IT
The 189 rejected Data/IT applications are spread over 135 program names (the image shows the names with the most rejections). "Data Engineer" was rejected 8 times (4 + 4 under two spellings, "Data Engineer" and "Data engineer") and never granted. Several AI programs were rejected, for example "Pythonutvecklare inriktning AI" (4 times).

![1e](images/1e_rejected_data_it_per_name.png)

### f) Granted applications per provider and program name within Data/IT
All 31 combinations were granted once each. Nackademin had 7 of the 31 granted Data/IT programs, almost one in four, which makes it The Skool's largest competitor in Data/IT. Note that one provider can have several administrative units (for example EC Utbildning in Göteborg, Malmö and Stockholm).

![1f](images/1f_granted_data_it_per_provider_and_name.png)

### g) Top 5 counties by granted applications
The first run showed "Flera kommuner" (several municipalities) at the top with 103 granted. It is not a county, so it was excluded with `<>`. Top 5: Stockholm 89, Västra Götaland 89, Skåne 45, Jönköping 19, Östergötland 18. Stockholm and Västra Götaland together account for 39 % of all granted applications. The image shows both runs.

![1g](images/1g_top5_counties_granted.png)

### h) Share of distance and campus-bound programs per education area
Calculated with `CASE WHEN`. Distance and campus-bound add up to 100 % in every area. Data/IT is mainly campus-bound (75.5 %). Health care and social work has the highest share of distance programs (72.4 %) among the larger areas. The number of applications is shown next to each share, since shares based on very few applications (Law 4, Journalism 5) are uncertain.

![1h](images/1h_share_distance_bound_per_area.png)

### i) Programs containing the word "AI"
A regular expression with word boundaries (`(?i)\bAI\b`) was used, so that words such as "Trainee" or "Maintenance" are not counted. 48 applications contain the word AI. Only 2 were granted (4 %) and 46 were rejected.

![1i](images/1i_programs_with_ai.png)
![1i decisions](images/1i_ai_decisions.png)

## Task 2: Data-driven decisions

### 2a) Window function: does the size of an application affect the decision?
**Why it matters:** The Skool has to decide how large a program to apply for.

`NTILE(4) OVER (ORDER BY "Sökta platser totalt")` splits the applications into four groups of 296 by requested seats. Granted share: smallest group (12 to 80 seats) 43.2 %, then 33.1 %, 32.1 % (exactly 105 seats) and largest group (105 to 175 seats) 47.6 %. Mid-sized applications were granted least often. Many applications request exactly 105 seats, so `NTILE` splits those between groups 2 to 4, which makes the borders around 105 somewhat arbitrary.

![2a](images/2a_size_vs_approval.png)

### 2b) Set operation: where are the white spots for Data/IT?
**Why it matters:** shows where The Skool could start a Data/IT program with less local competition.

Two `EXCEPT` queries. Counties where Data/IT was applied for but never granted: Blekinge, Dalarna, Gävleborg, Jönköping, Norrbotten, Värmland, Västerbotten, Västmanland and Örebro. Counties with no Data/IT application at all: Jämtland, Södermanland, Uppsala and Västernorrland. Uppsala stands out as a large region next to Stockholm.

![2b](images/2b_white_spots_counties.png)

### 2c) Regex: does the language of the program name matter?
**Why it matters:** helps The Skool choose a name for a new program.

A regular expression tags Data/IT program names containing a common English job title (developer, engineer, designer, analyst and others). "Specialist" was excluded since it is the same word in Swedish. Swedish/other names: 21 of 143 granted (14.7 %). English names: 10 of 77 granted (13.0 %). The difference corresponds to about one application, so the language of the name does not appear to matter. Together with task 1i this suggests that the content of the name (AI) matters, but not the language.

![2c](images/2c_name_language_vs_approval.png)

## Data quality and limitations

- One application has the decision **Återkallad** (withdrawn), so granted plus rejected is 1183, not 1184.
- **Spelling variants in program names:** the same program can appear with different capitalisation or hyphens (for example "UX Designer" and "UX-designer"). They are counted as separate names in tasks 1d to 1f. They were not normalised, since the task asks for the program names as they appear in the data.
- **Hidden whitespace:** "Fullstack Developer" and ".NET Developer" appear twice in task 1e with seemingly identical names, most likely because of extra spaces. This could be cleaned with `TRIM()` but was left as is.
- **"Flera kommuner"** in the county column means the program runs in several municipalities. Such programs may also be given in the counties listed as white spots in task 2b. Table 4 in the source file would be needed to resolve this.
- The analysis covers one application round (2025) only, so no trends over time can be concluded.

## AI usage

I used an AI coding assistant as a sounding board for planning, query suggestions and documentation. I treated it as a partner rather than an authority: every query was run and every result validated by me, and every result in this project is one I can explain. Two examples of where my judgment changed the outcome:

**Asking questions others would not ask.** The first suggestions for task 2 were standard rankings, such as approval rate per education area. I rejected them because they would not give The Skool an edge over competitors running the same analysis. The questions I chose instead, on application size, white spots and naming language, produced two actionable findings and one useful null result.

**Treating data issues as findings.** When spelling variants appeared in the program names, the suggestion was to leave them for later. I required them to be documented even if they were not corrected, since an undocumented issue becomes a hidden error in every analysis built on the data. The same principle applies to the hidden whitespace and the withdrawn application, all listed under Data quality and limitations.
