# Overall Root Cause Investigation
## SaaS Product Analytics & Root Cause Analysis

### 1. Investigation Overview

The purpose of this investigation is to identify where users experience difficulties progressing through the SaaS product journey and examine whether feature adoption, user characteristics, acquisition sources, and product event behavior help explain the observed funnel performance.

The investigation uses seven synthetic datasets and Snowflake SQL to analyze user registration, product engagement, feature adoption, and sequential funnel completion.

**Main investigation areas:**
- Product funnel conversion and drop-off.
- User behavior and event distribution.
- User-type and acquisition-source differences.
- Overall feature adoption and usage intensity.
- Multi-feature adoption patterns.
- Feature adoption across funnel completion groups.

### 2. Overall Funnel Performance

The sequential product funnel contains five stages:

1. Registration
2. First Login
3. Dashboard Exploration
4. Core Feature Usage
5. Product Value Action

| Funnel Stage | Users | Overall Conversion | Previous-Stage Conversion |
|---|---:|---:|---:|
| Registration | 10,000 | 100.00% | — |
| First Login | 7,137 | 71.37% | 71.37% |
| Dashboard Exploration | 3,599 | 35.99% | 50.43% |
| Core Feature Usage | 2,039 | 20.39% | 56.65% |
| Product Value Action | 971 | 9.71% | 47.62% |

**Key findings:**

- 71.37% of registered users reached the first login stage.
- Only 50.43% of users who logged in progressed to dashboard exploration.
- 56.65% of dashboard users reached core feature usage.
- 47.62% of users who reached core feature usage completed a product value action.
- Only 9.71% of all registered users completed the entire sequential funnel.

The largest stage-to-stage conversion loss occurred between First Login and Dashboard Exploration.

### 3. Funnel Drop-off Analysis

| Drop-off Category | Users | Percentage of Registered Users |
|---|---:|---:|
| Dropped at First Login | 2,863 | 28.63% |
| Dropped at Dashboard | 3,538 | 35.38% |
| Dropped at Core Feature | 1,560 | 15.60% |
| Dropped at Product Value | 1,068 | 10.68% |
| Completed All Stages | 971 | 9.71% |
| **Total** | **10,000** | **100.00%** |

**Key findings:**

- Dashboard exploration has the largest absolute drop-off, with 3,538 users.
- It also represents the largest share of registered users lost at a single stage: 35.38%.
- Product Value Action has the lowest stage-to-stage conversion rate, at 47.62%.
- The overall funnel completion rate is only 9.71%.

**Investigation interpretation:**

The transition from login to dashboard exploration is the most prominent observed funnel bottleneck by user volume. The transition from core feature usage to product value action also deserves attention because it has the lowest stage-to-stage conversion rate.

These results identify where users leave the funnel, but they do not independently explain why they leave.

### 4. User Segment Analysis

#### 4.1 Free vs Paid Users

| Metric | Free Users | Paid Users |
|---|---:|---:|
| Registered Users | 7,096 | 2,904 |
| Login Conversion | 71.18% | 71.83% |
| Dashboard Conversion | 36.25% | 35.37% |
| Core Feature Conversion | 20.41% | 20.35% |
| Product Value Conversion | 9.95% | 9.13% |

**Findings:**

- Paid users have a slightly higher login conversion rate.
- Free users have slightly higher dashboard, core feature, and final product value conversion.
- The differences between the two user types are relatively small.

**Interpretation:**

The available results do not show a substantial funnel performance difference between Free and Paid users. User type alone does not provide a strong explanation for the overall funnel drop-off.

#### 4.2 Acquisition Source Analysis

| Acquisition Source | Registered Users | Final Product Value Users | Final Conversion |
|---|---:|---:|---:|
| Email | 2,101 | 213 | 10.14% |
| Google Ads | 1,922 | 177 | 9.21% |
| Organic | 1,938 | 167 | 8.62% |
| Referral | 1,981 | 197 | 9.94% |
| Social Media | 2,058 | 217 | 10.54% |

**Findings:**

- Social Media has the highest final funnel conversion at 10.54%.
- Organic has the lowest final conversion at 8.62%.
- Email has a final conversion rate of 10.14%.
- No acquisition source performs best at every funnel stage.

**Interpretation:**

Acquisition source is associated with some differences in observed funnel performance. However, the differences are modest. Acquisition cost, revenue, and customer lifetime value are not available, so marketing channel profitability cannot be determined.

### 5. Product Event Behavior Analysis

The product event dataset contains:

- 100,000 recorded events.
- 10,000 distinct event users.
- Eight event types.
- 907 active event dates.

Event distribution:

| Event Name | Events | Unique Users | Average Events per User |
|---|---:|---:|---:|
| signup | 12,655 | 7,182 | 1.76 |
| invite_member | 12,574 | 7,182 | 1.75 |
| create_report | 12,534 | 7,159 | 1.75 |
| view_dashboard | 12,523 | 7,174 | 1.75 |
| login | 12,488 | 7,137 | 1.75 |
| use_automation | 12,465 | 7,176 | 1.74 |
| view_settings | 12,446 | 7,105 | 1.75 |
| export_data | 12,315 | 7,138 | 1.73 |

**Findings:**

- Event distribution is relatively balanced across the eight event types.
- Each event represents approximately 12.32%–12.66% of all recorded events.
- Average event frequency ranges from 1.73 to 1.76 per unique user.
- Event frequency alone does not establish meaningful product engagement.

**Interpretation:**

The event distribution does not reveal one event type with dramatically higher activity. Therefore, event volume alone is insufficient to explain the low funnel completion rate.

The actual registration reference is `DIM_USERS.SIGNUP_DATE`, not the `signup` event. The first meaningful non-signup activity analysis found that 52.35% of users had such activity within 30 days and 88.80% within 90 days.

### 6. Feature Adoption Investigation

#### 6.1 Overall Feature Adoption

| Feature | Adopted Users | Adoption Rate |
|---|---:|---:|
| Export | 4,568 | 45.68% |
| Automation | 4,509 | 45.09% |
| Dashboard | 4,491 | 44.91% |
| Collaboration | 4,471 | 44.71% |
| Reports | 4,462 | 44.62% |

**Findings:**

- Export has the highest adoption rate.
- Reports has the lowest adoption rate.
- The difference between the highest and lowest adoption rates is only 1.06 percentage points.
- All five features have adoption rates below 50%.

**Interpretation:**

Feature adoption is relatively balanced. No single feature stands out as having dramatically lower adoption than the others.

#### 6.2 Feature Usage Intensity

| Feature | Average Usage per Adopted User |
|---|---:|
| Dashboard | 20.25 |
| Automation | 20.06 |
| Export | 19.95 |
| Reports | 19.87 |
| Collaboration | 19.75 |

**Findings:**

- Dashboard has the highest average usage intensity.
- Collaboration has the lowest.
- The difference between these values is relatively small.

Adoption rate measures how many users have a recorded feature usage entry. Usage intensity measures recorded usage among adopters. Neither measure alone establishes whether users successfully obtain product value.

#### 6.3 Multi-Feature Adoption

| Adopted Features | Users | Percentage |
|---|---:|---:|
| 0 | 513 | 5.13% |
| 1 | 2,086 | 20.86% |
| 2 | 3,337 | 33.37% |
| 3 | 2,711 | 27.11% |
| 4 | 1,157 | 11.57% |
| 5 | 196 | 1.96% |

**Findings:**

- 59.36% of users adopted zero, one, or two features.
- 40.64% adopted three or more features.
- 5.13% had no recorded adoption among the five analyzed features.
- Only 1.96% adopted all five features.
- Exactly two features is the most common adoption pattern.

**Interpretation:**

Broad feature adoption is not common in this dataset. However, the available results do not establish whether limited adoption is caused by poor onboarding, insufficient feature discovery, user needs, or other factors.

### 7. Feature Adoption Across User Segments

#### 7.1 User Type

- Free users adopted three or more features at 40.71%.
- Paid users adopted three or more features at 40.46%.
- Average adopted features were 2.26 for Free users and 2.23 for Paid users.

The multi-feature adoption patterns are similar between Free and Paid users.

#### 7.2 Company Size

- Medium companies had the highest three-or-more-feature adoption at 42.07%.
- Small companies recorded 40.37%.
- Large companies recorded 39.48%.

The differences are relatively modest.

#### 7.3 Acquisition Source

- Social Media had the highest three-or-more-feature adoption at 42.47%.
- Google Ads recorded 41.52%.
- Organic had the lowest rate at 39.53%.

Social Media also had the highest average adopted features per user, at 2.27.

**Interpretation:**

User type, company size, and acquisition source show some differences in multi-feature adoption. However, none of these segment comparisons establishes a root cause for the low funnel completion rate.

### 8. Feature Adoption vs Funnel Completion

The analysis compared individual feature adoption across five sequential funnel completion groups.

| Funnel Completion Group | Users |
|---|---:|
| No Login | 2,863 |
| Reached Login | 3,538 |
| Reached Dashboard | 1,560 |
| Reached Core Feature | 1,068 |
| Completed Product Value | 971 |

Feature adoption highlights:

- No Login: Reports leads at 46.80%.
- Reached Login: Export leads at 45.56%.
- Reached Dashboard: Export leads at 48.14%.
- Reached Core Feature: Export leads at 47.38%.
- Completed Product Value: Automation leads at 46.04%.

**Findings:**

- Export leads adoption in three of the five funnel groups.
- Automation leads among users completing the product value stage.
- Reports leads among users classified as No Login.
- Feature adoption rates do not increase consistently as users progress through the funnel.

**Important data observation:**

Some users classified as No Login have feature usage records. This occurs because the event-based funnel and feature usage data are separate sources. The analysis should not interpret a feature usage record as proof that a user completed a login event.

**Interpretation:**

The available analysis does not establish a consistent relationship between individual feature adoption and sequential funnel completion. Feature adoption alone cannot explain the observed funnel bottleneck.

### 9. Consolidated Root Cause Assessment

The investigation identifies three important areas for further examination.

#### Area 1: Dashboard Exploration Drop-off

**Evidence:**
- 3,538 users were lost between First Login and Dashboard Exploration.
- This is the largest stage-to-stage drop-off by user count.
- Only 50.43% of users who logged in reached dashboard exploration.

**Assessment:**

This is the strongest observed funnel bottleneck. The next investigation should examine whether dashboard discovery, navigation, onboarding guidance, or other user experience factors are associated with this drop-off.

The current analysis identifies the bottleneck but does not prove its underlying cause.

#### Area 2: Product Value Action Drop-off

**Evidence:**
- 1,068 users were lost between Core Feature Usage and Product Value Action.
- The stage-to-stage conversion rate is 47.62%, the lowest among the funnel transitions.

**Assessment:**

A substantial proportion of users who reach core feature usage do not proceed to a recorded product value action. Further investigation should examine the relationship between core feature activity and actions such as exporting data or inviting team members.

The current data does not establish why these users fail to progress.

#### Area 3: Limited Broad Feature Adoption

**Evidence:**
- 59.36% of users adopted two or fewer of the five analyzed features.
- Only 1.96% adopted all five features.
- Overall feature adoption rates range from 44.62% to 45.68%.

**Assessment:**

Broad feature adoption is limited in the dataset. Further investigation could examine feature discovery and whether users understand the purpose and value of available features.

However, the balanced adoption rates and lack of a consistent relationship with funnel progression mean that limited feature adoption cannot currently be identified as the direct cause of funnel drop-off.

### 10. Overall Investigation Conclusion

The most prominent observed issue is the loss of users between First Login and Dashboard Exploration, where 3,538 users fail to reach the next sequential stage. A second important issue occurs between Core Feature Usage and Product Value Action, where the stage-to-stage conversion rate falls to 47.62%.

Feature adoption is relatively balanced across the five analyzed features, but most users do not adopt more than two features. Differences across Free and Paid users, company sizes, and acquisition sources are relatively modest. The analysis does not show a consistent increase in feature adoption as users progress through the funnel.

Therefore, the strongest evidence points to two areas requiring deeper product investigation: dashboard exploration after login and conversion from core feature usage to product value action. Limited broad feature adoption is an additional area worth investigating, but it is not established as the cause of funnel abandonment.

### 11. Limitations

- All datasets are synthetic and do not represent verified real-company behavior.
- The funnel uses the available event history rather than a fixed activation window.
- Event history spans 907 active dates.
- Feature usage is measured over the available history rather than a fixed observation window.
- Feature usage and event-based funnel data are separate sources.
- Usage frequency does not necessarily represent meaningful product value.
- The investigation is descriptive and does not establish causation.
- No user interviews, usability tests, session recordings, or direct feedback are included.
- Acquisition costs, revenue, and customer lifetime value are not included in the acquisition-source assessment.

### 12. Recommended Next Investigation Areas

1. Examine user activity immediately before and after the dashboard exploration stage.
2. Investigate whether onboarding and dashboard discovery are associated with the login-to-dashboard drop-off.
3. Examine the sequence and timing of core feature usage and product value actions.
4. Compare feature adoption within consistent post-registration observation windows.
5. Examine retention and engagement patterns to understand whether users continue using the product after initial activity.
6. Use qualitative evidence, such as user interviews or usability testing, to investigate possible reasons behind the observed drop-offs.

**Final assessment:** The analysis identifies the main funnel bottlenecks and several supporting product usage patterns. It provides evidence-based investigation priorities, but further behavioral and qualitative evidence is required to confirm the underlying root causes.
