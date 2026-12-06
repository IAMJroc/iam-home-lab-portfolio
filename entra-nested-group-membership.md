# Microsoft Entra ID | Nested Group Membership and Audit Logs

I configured nested group membership in a Microsoft Entra ID lab, verified how direct and transitive membership appear in the portal, and traced the change in the directory audit log.

| Step | Verification | Evidence |
| --- | --- | --- |
| 1 | The parent group, `LAB-AllStaff-Access`, was a cloud security group with assigned membership and initially had zero direct members. | [Parent configuration](entra-nested-01-nested-group-parent-configuration.png) |
| 2 | The parent’s **Direct members** view showed the child group, `LAB-HR-Delegation`, as its single direct member. | [Parent direct members](entra-nested-02-parent-direct-members-child-group.png) |
| 3 | The child group’s **Direct members** view showed one test user. | [Child direct members](entra-nested-03-child-group-direct-user.png) |
| 4 | The parent’s **All members** view showed both the child group and the test user, confirming the user’s transitive membership. | [Parent all members](entra-nested-04-parent-all-members-nested-user.png) |
| 5 | The audit log recorded a successful **Add member to group** event under **GroupManagement**. | [Audit activity](entra-nested-05-nested-group-audit-success.png) |
| 6 | The **Target(s)** and **Modified Properties** tabs recorded the group targets and the parent group value set by the change. | [Targets](entra-nested-06-nested-group-audit-targets.png) · [Modified properties](entra-nested-07-nested-group-audit-properties.png) |

For IAM troubleshooting, I can compare the two membership views to trace how a user became a member of a group, then use the audit log to confirm the membership change. This lab validated directory membership and the audit trail. Application access was outside the scope of the test.

The screenshots use solid black redactions over account and directory identifiers.
