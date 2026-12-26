I’ll keep the email to Zuza for later, together with the outstanding cash flow questions.

I would continue immediately after **Data Quality**, using the following three subsections.

---

### Data Proxying

As described in Section 4.1.5 of the TDD, currencies accounting for more than 5% of the relevant banking book cash flows are modelled separately, subject to a minimum aggregate coverage of 90%.

As of 31 December 2025, EUR and USD represented approximately 98% of total absolute cash flows. The remaining currencies (GBP, CAD and JPY) are modelled using EUR interest rate curves.

Additional proxies are applied within the SS&C cash flow generation process, as documented in Section 5.2.2 of the Cashflow Generation Methodology Approach Documentation.

**Table xx. Overview of interest rate proxies**

| Exposure | Proxy applied | Model Validation assessment |
|---|---|---|
| GBP, CAD and JPY exposures | EUR interest rate curves | Limited share of total cash flows. Differences in interest rate dynamics across currencies may affect the estimated risk. |
| Bundesbank nostro balances | €STR instead of the ECB Deposit Facility Rate | Both rates reflect short-term EUR interest rate conditions, although differences between the two rates may arise. |
| Instruments referencing EURIBOR 7D | €STR | The proxy retains a short-term EUR reference rate but introduces a difference in tenor and benchmark characteristics. |

*Source: TDD, Section 4.1.5, and Cashflow Generation Methodology Approach Documentation, Section 5.2.2.*

The validator considers the currency materiality thresholds reasonable given the concentration of the portfolio in EUR and USD. However, the share of cash flows alone provides limited evidence of the contribution of the remaining currencies to hVaR. This also depends on their maturity profile, interest rate sensitivity and the historical movements of the respective interest rate curves.

### Data Transformations

As described in Section 4.1.6 of the TDD, the input data are fed directly into the hVaR model within the SS&C platform.

Prior to cash flow generation, source-system data undergo several transformations to meet the SS&C data specifications. These include product classification, mapping of source-system attributes, standardisation of data formats and, where necessary, replacement of missing or incomplete attributes.

Within the hVaR calculation, historical interest rate differences over the one-year horizon are applied to the reporting-date interest rate curves to generate scenario-specific curves. Intermediate rates are derived through linear interpolation where the required maturity falls between available curve nodes.

The validator considers the documented transformations consistent with the requirements of the cash flow generation and valuation processes. The methodology underlying the generation and application of interest rate shocks is assessed separately in the Model Methodology section.

### Use of Expert Judgement

Section 4.1.7 of the TDD identifies the treatment of Additional Tier 1 (AT1) instruments as the main application of expert judgement to the hVaR model inputs.

Although AT1 instruments are contractually perpetual, their effective maturity is assumed to be the first call date following the end of the current Local Corporate Plan horizon. Where the Corporate Plan reflects a decision to call an instrument within the planning horizon, the corresponding call date is used. Treasury confirmed this treatment, which was supported by Treasury Risk as Model Sponsor.

The rationale is to avoid projecting coupon payments indefinitely, which could result in an excessively long duration and distort interest rate sensitivities.

Expert judgement is also applied upstream in the cash flow generation process. As documented in Section 5.1.7 of the Cashflow Generation Methodology Approach Documentation, this includes the mapping of Abacus products to the SS&C product hierarchy, the replacement of selected Abacus attributes with RCO values where these are considered more reliable, and the assignment of approved default values where required information is unavailable.

The validator considers the use of the Corporate Plan a reasonable basis for reflecting management’s intended exercise of AT1 call options. However, where no explicit call decision exists, the assumed exercise of the first call option following the planning horizon remains subject to uncertainty. A later redemption would extend the projected coupon stream and defer principal repayment, potentially affecting the estimated interest rate sensitivity.

---

**For us, outside the TVR**, I would keep two points open for independent testing.

- **EUR currency proxy** — quantify its impact on hVaR. The approximately 2% cash flow share is encouraging but insufficient to establish immateriality.
- **AT1 call-date assumption** — assess the sensitivity of the results to a later redemption date. This is particularly relevant given the EUR 350 million principal exposure shown in the replication workbook.

I would leave both conclusions open until we investigate them. Neither warrants a finding at this stage based on the evidence reviewed.
