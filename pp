Data Proxying
As described in Section 4.1.5 of the TDD, currencies accounting for more than 5% of the relevant banking book cash flows are modelled separately, subject to a minimum aggregate coverage of 90%.

As of 31 December 2025, EUR and USD represented approximately 98% of total absolute cash flows. The remaining currencies (GBP, CAD and JPY) are modelled using EUR interest rate curves.

Upon request from Model Validation, Treasury clarified that the EUR projection curve for exposures denominated in non-material currencies is assigned based on the reference rate tenor sourced from RCO, independently of the coupon payment frequency. For example, a CAD loan referencing three-month Term CORRA would be mapped to EURIBOR 3M, whereas a loan referencing daily compounded CORRA would be mapped to €STR, even if both instruments pay interest quarterly.

The validator considers the mapping based on the reference rate tenor conceptually appropriate, as it preserves the distinction between overnight and term reference rates. However, the proxy does not capture differences in interest rate dynamics across currencies.

Given the concentration of the portfolio in EUR and USD, the validator considers the currency materiality thresholds reasonable. Nevertheless, the contribution of the remaining currencies to hVaR also depends on the maturity profile and interest rate sensitivity of the underlying exposures.

The TDD does not specify the criteria used to assign EUR projection curves to exposures denominated in non-material currencies. This omission is captured under the documentation finding (Finding XX).
Data Transformations
As described in Section 4.1.6 of the TDD, the model inputs are fed directly into the hVaR calculation within the SS&C platform.

Upon request from Model Validation, Treasury clarified that RiskWatch converts cash flows into EUR before passing them to downstream risk calculations. Regulatory Reporting provides a single reporting-date FX rate against EUR for each currency, sourced from Abacus. The same FX rates apply to baseline and scenario-specific cash flows.

The validator considers this treatment appropriate, as it isolates the impact of interest rate movements from changes in exchange rates.

The TDD does not describe the source, timing or application of FX rates when converting baseline and scenario-specific cash flows into EUR. This omission is also captured under the documentation finding (Finding XX).

The transformations associated with the generation and application of historical interest rate shocks are assessed in the Model Methodology section.
Use of Expert Judgement
Section 4.1.7 of the TDD identifies the treatment of Additional Tier 1 (AT1) instruments as the only application of expert judgement to the hVaR model inputs.

Although AT1 instruments are contractually perpetual, their effective maturity is assumed to be the first call date following the end of the current Local Corporate Plan horizon. Where the Corporate Plan reflects an earlier call decision, the corresponding call date is used. Treasury Risk, as Model Sponsor, supported this assumption.

The rationale is to avoid projecting coupon payments indefinitely, which could result in an excessively long duration and distort interest rate sensitivities.

The validator considers the Corporate Plan a reasonable basis for reflecting management’s intended exercise of AT1 call options. However, where no explicit call decision exists, the assumed exercise of the first call option following the planning horizon remains subject to uncertainty. A later redemption would extend the projected coupon stream and defer principal repayment, potentially affecting the estimated interest rate sensitivity.
