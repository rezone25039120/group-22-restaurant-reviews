# Group 22 commit plan

Dataset DS070 is the Restaurant Reviews CSV linked from the group brief. This repository starts with a worked example. The group prepares its own assessed analysis and report under the course instructions.

## Proposed work

| Member | Work to complete and commit | Example commit message |
| --- | --- | --- |
| Shakib Hossain | Verify DS070 import, rating handling, date overlap and duplicate-review rules. Record counts before and after cleaning. | Document DS070 cleaning rules and sample counts |
| MD Fahminul Islam Fahim | Check the hypotheses, choice of taught test and expected cell counts. Reproduce the test and record the interpretation. | Verify the proportion test and its assumptions |
| Iqbal Hossain | Generate the R chart and contingency table. Reconcile both with the final analysis counts. | Generate and verify the chart and contingency table |
| Md Rezone Ahmed | Review the report against the rubric, reconcile numbers and appendices, and assemble the submission as designated submitter. | Reconcile report findings with the final R outputs |
| Fifth member, pending | Review the literature and limitations or take another concrete task agreed by the group. | Review the literature and study limitations |

Review the proposed split together. Each person commits the work they actually complete under their own Git identity. Use short branches and a teammate review where useful, then merge the reviewed changes to main. At submission, reconcile the real Git log and select three commits with their hashes, messages and impact. Each student can use their own supporting commits for the separate reflection.

## Run the worked example locally

From the project folder, with the supplied CSV in the parent folder:

    Rscript .\Analysis.R '..\Restaurant reviews.csv' '.\analysis_output'

Kaggle source: https://www.kaggle.com/datasets/joebeachcapital/restaurant-reviews
