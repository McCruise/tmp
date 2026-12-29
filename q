### 4.2.1 Sensitivity of hVaR to the exclusion of historical observation periods

Section 4.1.2 identified that the 20 largest portfolio losses originate from historical scenarios dated between December 2022 and March 2023. Model Validation therefore investigated the extent to which the 99.9% hVaR estimate depends on the inclusion of this period in the historical sample.

To place this concentration into context, Model Validation systematically excluded rolling periods of four consecutive calendar months across the historical observation window and recalculated the 99.9% portfolio hVaR using the remaining scenarios. The portfolio composition and quantile estimation methodology were held constant. In total, 117 overlapping exclusion periods were assessed.

**Figure X. Sensitivity of 99.9% portfolio hVaR to the exclusion of four consecutive months**

*[Insert the graph here]*

**Table X. Five exclusion periods resulting in the largest absolute changes in portfolio hVaR**

| Excluded period | Scenarios removed | Revised hVaR (EUR m) | Change (EUR m) | Change (%) |
|---|---:|---:|---:|---:|
| Dec 2022 – Mar 2023 | 87 | 71.8951 | −6.6441 | −8.460% |
| Jan 2023 – Apr 2023 | 85 | 74.9481 | −3.5911 | −4.572% |
| Feb 2023 – May 2023 | 86 | 74.9491 | −3.5901 | −4.571% |
| Mar 2023 – Jun 2023 | 88 | 75.8183 | −2.7210 | −3.464% |
| May 2017 – Aug 2017 | 89 | 78.5446 | +0.0053 | +0.007% |

*Reference hVaR based on the full sample of 2,596 scenarios amounts to EUR 78.5392 million.*

The exclusion of December 2022 to March 2023 results in the largest reduction in hVaR, amounting to EUR 6.64 million (8.46%). The four most influential exclusion periods all include March 2023, which contains both observations used in the interpolation of the 99.9% quantile. Across the remaining 113 exclusion periods, the absolute relative change in hVaR does not exceed 0.007%.

The results demonstrate that the sensitivity of hVaR to the composition of the historical sample is highly concentrated in a specific period. This is consistent with the exceptional magnitude of the interest rate movements identified in Section 4.1.3.

It should be noted that the historical scenarios are constructed using overlapping one-year interest rate movements. Consequently, excluding scenarios dated within a four-month period does not eliminate the influence of the underlying interest rate movements from all remaining scenarios.

**Model Validation assessment**

Model Validation considers the observed sensitivity an inherent limitation of historical simulation at the 99.9% confidence level, where a limited number of observations determine the risk estimate. The concentration is economically explainable and does not, in itself, indicate a methodological deficiency.

However, the results highlight the potential for changes in hVaR driven solely by the evolution of the historical observation window, even in the absence of changes to the underlying portfolio. Model Validation considers it important that the impact of historical scenarios entering and leaving the observation window is captured in ongoing monitoring and explained separately from changes in portfolio risk.


This is relevant. **The TDD already recognises the risk identified by our sensitivity analysis** and provides for annual monitoring of the appropriateness of the ten-year observation window, including escalation and potential mitigating measures.

I would therefore replace the final assessment in Section 4.2.1 with the following.

**Model Validation assessment**

The results demonstrate that the 99.9% hVaR estimate is particularly sensitive to the inclusion of the interest rate movements observed during late 2022 and early 2023. The eventual exclusion of such periods from the rolling historical window may result in a reduction in estimated risk even where the underlying portfolio remains unchanged.

Model Validation notes that this limitation is recognised in Section 9 of the TDD, which requires an annual assessment of the appropriateness of the ten-year observation window, including the monitoring of volatility across sub-periods and the continued representation of periods of market stress. The monitoring framework also provides for escalation and potential mitigating measures, including adjustments to the observation window, weighting procedures and the inclusion of additional stress periods.

Model Validation considers the proposed monitoring framework appropriate in principle. However, given the observed sensitivity, **the assessment would benefit from explicitly quantifying the impact of changes in the historical observation window on hVaR**, as changes in overall historical volatility may not fully capture the influence of individual tail scenarios.

---

That last point is important. Monitoring volatility and monitoring the stability of the 99.9% quantile are two different things. I would retain this as a point to revisit when we assess model monitoring, before deciding whether a recommendation is warranted.

