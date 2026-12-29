### 4.2.2 Sensitivity to the length of the historical observation window

Model Validation assessed the sensitivity of the 99.9% portfolio hVaR to the length of the historical observation window by progressively reducing the calibration period from ten to three years, while maintaining a common observation end date of 31 December 2025.

**Table X. Sensitivity of portfolio hVaR to the length of the historical observation window**

*[Insert the Excel table here]*

The estimated hVaR increases progressively from EUR 78.54 million to EUR 79.23 million as the observation window is shortened, representing a maximum relative increase of 0.88%.

All observation windows considered retain the three largest portfolio losses, corresponding to 2, 3 and 6 March 2023. Consequently, the observed variation is entirely attributable to the change in the quantile interpolation rank resulting from the reduction in sample size.

For the three-year observation window, the sample comprises only 778 scenarios, resulting in a theoretical rank of 0.778. Under the boundary convention applied in the independent calculation, the hVaR estimate therefore coincides with the maximum observed loss.

**Model Validation assessment**

The limited variation observed across the alternative calibration periods should be interpreted with caution. The apparent stability of hVaR reflects the retention of the same extreme historical scenarios across all windows considered and provides limited evidence regarding the appropriateness of the ten-year calibration period.

The results also illustrate the limited number of observations available for estimating the 99.9% quantile, even under the ten-year calibration window. Shortening the observation period further increases reliance on individual extreme observations.
