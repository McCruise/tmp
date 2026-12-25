

---

### Data Quality

In this section we assess the quality of the input data used for the quantification of IRRBB and the adequacy of the controls established to ensure their completeness, accuracy and consistency.

#### Historical and current interest rate curves

The interest rate curves sourced from Asset Control are subject to the data quality controls established under the Group Multi-Curve Framework (GAME-17993). As described in Section 5.1.1 of the Cashflow Generation Methodology, these include checks for missing or stale observations and material deviations in interest rates.

The validator considers the aforementioned controls relevant given that inaccuracies in the historical interest rate curves may affect the magnitude of the historical shocks, whereas inaccuracies in the current curves may affect both the projection and discounting of cash flows.

*[Insert results of independent data quality checks once performed.]*

#### Baseline and scenario-specific cash flows

The quality of the cash flows generated within SS&C RiskWatch depends on the completeness and accuracy of the underlying position data, contractual information, market data, product mappings and behavioural assumptions.

Sections 5.1.4 and 8.2 of the Cashflow Generation Methodology describe the controls established throughout the cash flow generation process. In addition, the validator reviewed the documentation provided by SS&C describing the automated data validation checks and the conditions triggering email notifications to SCB AG.

The following table summarises the controls relevant to the assessment of the quality of the cash flows entering the hVaR calculation.

**Table X. Overview of data quality controls**

| Processing stage | Responsible party | Description of controls |
|---|---|---|
| Input data preparation | SCB AG Regulatory Reporting | Reconciliation of input data against alternative data sources to verify completeness and correctness. Verification of product hierarchy mappings and sign-off of the input files. |
| Data transfer | SCB AG Regulatory Reporting | Comparison of the files transferred via Regnology against the original signed-off files. |
| Package download and unpacking | SS&C | Automated verification of file naming conventions, corresponding trigger files, directory structure and presence of mandatory files. |
| Scenario generation | SS&C | Verification of the availability of the historical time series file required for scenario generation. Its absence results in a failed scenario generation and an automatic escalation to SS&C support. |
| Data loading | SS&C | Verification of record formats, header identifiers and compliance with predefined field specifications and permitted values. |
| Cash flow generation | SS&C | Identification and logging of processing and calculation errors within RiskWatch. Automated notifications are triggered depending on the nature of the error. |
| Cash flow completeness | SCB AG Regulatory Reporting | Reconciliation and completeness checks described in the separate Cashflow Process Control document. |
| Cash flow correctness | SCB AG Treasury Risk | Independent recalculation of cash flows for a risk-based sample of instruments and investigation of differences against the vendor-generated cash flows. |

*Sources – Cashflow Generation Methodology, Section 8.2, SCB – Data Validation – Automated Functions and Email Alert Conditions – SCB.*

With regard to the automated controls performed by SS&C, the notification process distinguishes between successful runs, failures attributable to input data and other processing failures.

In the event of an input data error, SCB AG receives a detailed notification describing the identified issue. Where the error occurs during the loading of CSV files, the corresponding audit log is attached, identifying the affected records and the reason for the failure. Other processing failures trigger an internal investigation by SS&C through its ServiceNow ticketing system, with SCB AG receiving a failure notification.

The validator also reviewed the successful completion notification for the reporting date 31 December 2025, iteration 14. The notification confirms the successful delivery of the reporting package to Regnology. Furthermore, SS&C confirmed that a review of the underlying RiskWatch logs for this iteration did not identify any material errors and that the generated cash flows are automatically available for the hVaR calculation.

**The validator acknowledges that the automated checks performed by SS&C address several risks associated with data transfer, file completeness and technical processing. However, the scope of these checks is primarily technical. As explicitly stated in Section 8.2.2 of the Cashflow Generation Methodology, the vendor does not perform checks on the reasonableness of the underlying input data, as these are covered by the upstream input data controls.**

**Furthermore, the successful completion notification reviewed by the validator provides limited information on the completeness and correctness of the processed population. In particular, it does not provide a reconciliation of the number of positions submitted and successfully processed, the application of default values or the completeness of the generated cash flows across the historical scenarios.**

The validator therefore also considered the additional controls performed by SCB AG. Section 8.2.3 of the Cashflow Generation Methodology describes the recalculation of cash flows for a risk-based sample of instruments by Treasury Risk. Furthermore, Section 7 documents the development testing performed for both baseline and scenario-specific cash flows.

The validator considers the recalculation of selected cash flows an appropriate means of assessing the correctness of the vendor-generated cash flows. However, the level of assurance obtained depends on the coverage of the selected instruments, their contractual characteristics and the scenarios considered.

**The validator further notes that, according to Section 7 of the Cashflow Generation Methodology, the testing of scenario-specific cash flows was performed as part of implementation testing and does not form part of the recurring control framework.**

**Overall, while the existing controls provide a degree of assurance over the quality of the model inputs, the evidence available to the validator remains insufficient to establish whether errors affecting the completeness and correctness of the generated cash flows would be consistently identified during subsequent model runs. This is of particular relevance given the limited visibility of intermediate scenario-specific cash flows and their direct impact on the resulting P&L distribution and hVaR estimate. This has been included under Issue #2.**

---

