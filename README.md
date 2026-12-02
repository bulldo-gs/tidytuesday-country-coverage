# Who disappears from a country chart?

A ten-minute TidyTuesday chart critique for December 1, 2026. Learners predict what excluding entries with no recorded country will do to six category shares, then change one such entry in a working copy and revise their caption.

**[Run the R notebook in your browser](https://bulldo.gs/demos/tidy-country-coverage/notebook.html)** · **[Download the worksheet for Sheets or Calc](https://raw.githubusercontent.com/bulldo-gs/tidytuesday-country-coverage/main/country-coverage.xlsx)**

## Student exercise

1. Open the notebook, predict the category that will move most in percentage points, then run the original records. Compare the within-category coverage with each category’s share of the entire catalogue and its share of the known-country subset.
2. Switch to **Mark one missing record as known** and rerun with `INC_1677`. This changes a classification in a working copy. It assigns no actual country to a historical record.
3. Try `MAR_0009` instead. Explain how the denominator can change a category’s share even when that category’s own recorded count stays the same.
4. Write a two-sentence caption giving both denominators and the largest change. Explain what the data can tell you about catalogue coverage.

In the workbook, enter a prediction on **Investigate**, choose the scenario and event ID, and open **Counts** for the recalculated table and chart. The workbook contains aggregate counts and two case IDs. The browser notebook computes them from the source CSV.

## Rehearse a newsroom chart correction

[Open both editor previews in Datawrapper](https://bulldo.gs/demos/tidy-country-coverage/newsroom.html?utm_source=github&utm_medium=repository&utm_campaign=desk-correction). Create one draft from the [six-row snapshot](datawrapper/desk-snapshot.csv) and link another to the [corrected practice sheet](https://docs.google.com/spreadsheets/d/17YiDHnUMcnwU79sCwuqCeTvg3fE2YRrU-AbpIEcQXAY/edit#gid=0). These are fictional counts with the same category names as the course. The first draft retained 7, the linked draft picked up 8, and the control stayed at 10. The exercise also explains how two editors can repeat the change using their own copy.

## Run or adapt with R

Download the [pinned source CSV](https://raw.githubusercontent.com/rfordatascience/tidytuesday/c608a60d1798bbcd73ac50bb573e470444a18c28/data/2026/2026-12-01/catholic_miracles.csv) beside `coverage.ipynb`. Run the cells in Jupyter with an R kernel, or run `Rscript coverage.R` in that directory. Base R is sufficient. Edit `mark_one_as_known` and `case_id` to test your prediction. A case must match exactly one genuinely missing record.

The [weekly source and collection notes](https://github.com/rfordatascience/tidytuesday/tree/c608a60d1798bbcd73ac50bb573e470444a18c28/data/2026/2026-12-01) describe the compiled dataset and its contributing catalogues. The browser checks the pinned CSV’s SHA-256 before running. This repository distributes our original exercise under MIT and fetches the historical data from its source. Category shares describe this compilation.

[Original coverage chart and Google Sheets script](https://bulldo.gs/demos/tidy-country-coverage/) · [Separate instructor answer key](instructor/answer-key.md)


## Install the R lesson for a class

Choose the corrected source package for a first installation. For an update rehearsal, work one question in version 1.0.0 before installing 1.0.1. Both packages run the lesson on your computer.

```r
install.packages("learnr")
install.packages(
  "https://github.com/bulldo-gs/tidytuesday-country-coverage/releases/download/learnr-course-v1/bulldogscoverage_1.0.1.tar.gz",
  repos = NULL, type = "source"
)
learnr::run_tutorial("country-coverage", package = "bulldogscoverage")
```

[Download the original 1.0.0 lesson](https://github.com/bulldo-gs/tidytuesday-country-coverage/releases/download/learnr-course-v1/bulldogscoverage_1.0.0.tar.gz) or [browse its current R Markdown source](learnr/inst/tutorials/country-coverage/coverage.Rmd). RStudio can also list the installed lesson in its Tutorial pane.

Version 1.0.1 clarifies the last exercise and keeps the tutorial ID, tutorial version and exercise labels. In the tested local R profile, the submitted 1,799 answer returned after installing the correction. The second question stayed unanswered. Renaming the first exercise or increasing the tutorial version made the first question available again. A new browser using the same local R profile still showed the previous answer. A separate local storage directory started empty. Hosted tutorials can use browser storage; check the configuration where your students run the lesson.

## When does a missing observation count as zero?

Try the [five-visit bird checklist exercise for Sheets and R](https://github.com/bulldo-gs/ebird-checklist-workshop). Two survey visits omit the same species, but only one observer reported a complete checklist. Predict which visit contributes a non-detection before running Cornell’s `auk_zerofill()` on the complete lists. The fictional practice data and matching workbook are included.
