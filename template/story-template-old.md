# [Story title: outcome-focused]
 
## User story
 
**As a** [user/persona],  
**I want** [capability/action],  
**so that** [benefit/value].
 
## Context
 
- **Current behavior:** [What happens today.]
- **Problem / opportunity:** [Why this work matters.]
- **Affected users:** [Who is impacted.]
- **Business or product goal:** [The outcome this supports.]
- **Constraints:** [Compliance, performance, security, platform, data, or technical constraints.]
 
## Expected outcome
 
When this story is complete, [describe the end state from the user/product perspective].
 
## In scope
 
- [Capability or behavior included]
- [Included workflow or integration]
 
## Out of scope
 
- [Explicitly excluded capability]
- [Future or separately tracked work]
 
## Acceptance criteria
 
### Positive cases
 
- [ ] Given [precondition], when [user action], then [observable expected result].
- [ ] Given [precondition], when [user action], then [observable expected result].
 
### Negative cases
 
- [ ] Given [invalid/missing input or unauthorized state], when [user action], then [specific validation/error message] and [system state remains unchanged / no record is created / access is denied].
- [ ] Given [boundary condition], when [user action], then [expected boundary behavior].
- [ ] Given [integration or system failure], when [user action], then [user-facing fallback/message] and [data remains consistent / retry behavior occurs].
 
## Edge cases and boundaries
 
- [ ] Minimum value: [value] is accepted/rejected with [expected result].
- [ ] Maximum value: [value] is accepted/rejected with [expected result].
- [ ] Empty, null, whitespace-only, or malformed input is handled as [expected result].
- [ ] Duplicate, expired, inactive, or conflicting data is handled as [expected result].
- [ ] Concurrent or repeated actions do not create duplicates or inconsistent state.
 
## Permissions and security
 
- [ ] Unauthenticated users cannot [protected action].
- [ ] Users without the required role/permission cannot [protected action].
- [ ] Invalid, expired, or revoked credentials/tokens are rejected with [expected response].
- [ ] Malicious or oversized input is rejected/sanitized without exposing sensitive information or crashing the system.
 
## API / integration cases
 
> Include this section only when the story involves an API or external system.
 
- [ ] Valid request returns [expected status, payload, and side effect].
- [ ] Missing required field/header returns [status and error message].
- [ ] Invalid field type, format, or value returns [status and error message].
- [ ] Unauthorized request returns [status and error response].
- [ ] Resource not found returns [status and error response].
- [ ] Rate limit reached returns [status, headers, and retry guidance].
- [ ] Upstream service timeout/error returns [fallback behavior and user message].
- [ ] Malformed upstream response does not corrupt local data or expose internal errors.
 
## Dependencies
 
- **Blocked by:** [Jira ticket]
- **Related to:** [Jira ticket]
- **Requires:** [Design, API, data migration, third-party integration, or decision]
 
## Resources
 
- **Design:** [Figma/design link]
- **PRD / requirement document:** [Link]
- **API contract:** [Link]
- **Data model / migration:** [Link]
- **Analytics events:** [Link or event names]
- **Related customer feedback:** [Link]
 
## Definition of done
 
- [ ] All positive acceptance criteria are met.
- [ ] All agreed negative, boundary, permission, and integration cases are met.
- [ ] Unit, integration, and end-to-end tests are added or updated as appropriate.
- [ ] Code has been reviewed and merged according to team standards.
- [ ] Feature is deployed/rolled out according to the team process.
- [ ] Product owner or designated stakeholder has accepted the outcome.
- [ ] Relevant documentation, analytics, monitoring, and alerts are updated.