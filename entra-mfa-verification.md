# Microsoft Entra ID: MFA Verification Lab

**Author:** Julius Obasohan  
**Lab date:** December 9, 2026  
**Scope:** Guided hands-on verification in a personal test tenant.

## Objective

Verify an existing Microsoft Authenticator registration, observe a number-matching challenge, and review Entra sign-in evidence for the test account **HR Coordinator - Lab**.

## Work performed

1. Confirmed that Security defaults was already enabled; left it enabled.
2. Checked the user's Security info page. Microsoft Authenticator was already registered for push MFA, so no new registration was necessary.
3. Signed in using the test account and approved the Authenticator request. A subsequent fresh private-window test also displayed a number-matching challenge.
4. Reviewed the user's interactive sign-in logs. Several entries showed a previously satisfied first factor; these were not treated as proof of a fresh MFA approval.
5. Located the December 9, 2026 **7:34:13 PM local** event. Authentication Details showed **App requires multifactor authentication**, **Mobile app notification**, and **Succeeded: true**.
6. Checked Basic info for that event: **Authentication requirement: Multifactor authentication**, **Additional Details: MFA completed in Azure AD**, and **Status: Interrupted**. The application's name was My Signins and the resource was Microsoft Graph in the supporting view reviewed during the lab.

## Evidence and findings

| Evidence | Verified result |
| --- | --- |
| [Registered method](entra-mfa-01-method-registered.png) | Existing Microsoft Authenticator push MFA registration |
| [Authentication step](entra-mfa-03-authentication-success.png) | Mobile app notification succeeded at 7:34:13 PM |
| [Event Basic info](entra-mfa-04-event-basic-info.png) | MFA requirement and completion, with overall event marked Interrupted |

**Result:** The MFA authentication step succeeded. The overall event was marked **Interrupted**, so this lab does not claim that this event was a fully successful end-to-end application sign-in. The cause of the interruption was not established. The later approximately 8:07 PM challenge was observed, but its matching log was not verified.

This lab verified existing MFA behavior; it did not create a Conditional Access policy, newly enroll Authenticator, or prove that Security defaults caused this specific challenge. The event itself reported that the app required MFA.

## Skills practiced

Authentication-method verification, Microsoft Authenticator number matching, interactive sign-in log review, correlating timestamps, distinguishing authentication-step success from overall event status, and documenting evidence accurately.

## Privacy

Public copies use solid black boxes to cover the account address, device name, request/correlation IDs, user/session IDs, and tenant IDs where visible. Lab display names, timestamps, authentication requirements, and the Interrupted status remain visible. QR codes, setup keys, and unredacted account identifiers are not included.
