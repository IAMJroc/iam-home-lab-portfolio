# Microsoft Entra ID: SAML Single Sign-On Lab

**Author:** Julius Obasohan  
**Completed:** December 8, 2026  
**Result:** Successful SP-initiated SAML sign-in as HR Coordinator - Lab.

## Objective

Configure a non-gallery enterprise application in Microsoft Entra ID, assign a test user, and validate federated authentication through a SAML service provider and Entra sign-in logs. This is a guided hands-on lab in a personal test tenant.

## Environment and configuration

| Setting | Lab value |
| --- | --- |
| Identity provider | Microsoft Entra ID |
| Enterprise application | LAB-SAML-SSO |
| Service provider | SAML Test Service |
| Entity ID / request issuer | `748f981c36434853ae702032edae49e0` |
| Reply URL / ACS | `https://samltestapp.azurewebsites.net/SP/AssertionConsumer` |
| Logout URL | `https://samltestapp.azurewebsites.net/Logout` |
| NameID source | `user.userprincipalname` |
| Test account | HR Coordinator - Lab |
| Assignment | Direct user assignment, User app role |

The service provider used the enterprise application's Entra App Federation Metadata URL. Tenant-specific metadata URLs and identifiers are omitted from this public write-up. The Entity ID above belongs to the shared test service.

## Work performed

1. Created the LAB-SAML-SSO enterprise application and selected SAML single sign-on.
2. Investigated the initial SAML Toolkit endpoint, which returned **403: This web app is stopped**. Captured the hosting error and switched to SAML Test Service.
3. Configured the service provider Entity ID, ACS URL, logout URL, and user claims.
4. Assigned HR Coordinator - Lab directly to the application. The tenant plan did not support group-based application assignment.
5. Supplied Entra federation metadata to the service provider and initiated sign-in from the service provider in a private browser session.
6. Verified **SAML Login Success** and the expected lab user's display name in the returned claims.
7. Reviewed the Entra sign-in record for the lab user and LAB-SAML-SSO application. The record showed **Success** at `2026-12-08T07:27:48Z` (1:27:48 AM Central).

## Evidence

| Screenshot | What it demonstrates |
| --- | --- |
| [01 - Enterprise application](entra-saml-01-saml-enterprise-app-created.png) | Application created in Entra |
| [02 - Toolkit unavailable](entra-saml-02-saml-toolkit-service-unavailable.png) | Hosting dependency issue encountered during setup |
| [03 - SAML configuration](entra-saml-03-saml-test-service-configuration.png) | Entity ID, ACS, claims mappings, and active signing certificate |
| [04 - User assigned](entra-saml-04-saml-test-user-assigned.png) | Direct application assignment for the test user |
| [05 - SAML login success](entra-saml-05-saml-login-success.png) | Service provider accepted the SAML sign-in and displayed user claims |
| [06 - Successful sign-in log](entra-saml-06-saml-sign-in-log-success.png) | Success status, timestamp, test user, and authentication requirement |
| [07 - User and application](entra-saml-07-saml-sign-in-user-and-application.png) | Application name and corresponding sign-in details |

## Findings and scope

- Entra authenticated the test user and the service provider accepted the SAML response.
- The sign-in record showed **Single-factor authentication**. MFA enforcement and Conditional Access were not tested.
- Provisioning, SCIM, and authorization inside a production application were outside this lab's scope.
- The initial 403 indicated a stopped hosted test application; it was not evidence of an Entra authentication failure.
- The SAML setup and service provider success page demonstrate the SAML flow. No claim is made that the sign-in log's protocol field identified SAML.

## Privacy

Published copies use solid black redaction boxes over account addresses and tenant, user, application, object, session, request, and correlation identifiers where present. Lab display names, public test-service URLs, timestamps, status, and authentication results remain visible. Original unredacted screenshots and raw SAML tokens are excluded.

## Skills practiced

Enterprise application configuration, SAML federation, identity provider/service provider relationships, user assignment, claims mapping, sign-in validation, troubleshooting, log review, and evidence documentation.
