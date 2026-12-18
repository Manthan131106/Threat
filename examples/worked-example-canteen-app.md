# Worked example: threat-modelling a canteen pre-order app

This example uses **TiffinQ**, a fictional canteen app where students pre-order lunch and pay with UPI. It is small on
purpose, so you can see the whole method. Your portal model needs more elements, more threats and real evidence from
the config files.

## 1. Diagram

```mermaid
flowchart LR
  student["Student phone"] -- "F1 order, pay" --> api("TiffinQ API")
  staff["Canteen staff tablet"] -- "F2 mark ready" --> api
  api -- "F3 SQL" --> db[("Orders database")]
  api -- "F4 collect payment" --> upi["UPI payment provider"]
  upi -- "F5 payment callback" --> api
```

Trust boundaries: **TB1** internet to API (F1, F2, F5 cross it), **TB2** API to the payment provider (F4, F5), **TB3**
staff area to student area inside the API (staff routes).

## 2. Assets

| Asset | Owner | Sensitivity |
|---|---|---|
| Orders and payment status | Canteen manager | High (money) |
| Student phone numbers | College office | Medium (personal data) |
| Staff accounts | Canteen manager | High (can mark orders paid) |

## 3. Threats (six fields each)

| ID | Asset and owner | Boundary and entry point | Threat and precondition | Existing control and evidence | Rating and why | Mitigation and verification |
|---|---|---|---|---|---|---|
| T1 (S, T) | Orders, canteen manager | TB2, F5 callback | Anyone can post a fake "paid" callback because the callback signature is not checked | None: `verifyCallback` is commented out in `payments.js` line 42 | L4 x I4 = 16 High: free food at scale; the route is public | Verify the provider's signature; reject unsigned calls. Verify: post an unsigned callback to a local copy and see 401 |
| T2 (E) | Orders, canteen manager | TB3, F2 | A student calls the staff "mark ready" route because it only checks login, not role | Login check only (`routes/staff.js` line 8) | L3 x I3 = 9 Medium: needs a little skill; disrupts service, no money lost | Role check on staff routes. Verify: student account gets 403 |
| T3 (I) | Phone numbers, college office | TB1, F1 | Order IDs are sequential and `/orders/:id` shows the phone number of any order | No ownership check | L4 x I2 = 8 Medium | Check the order belongs to the caller. Verify: another student's ID gives 404 |
| T4 (R) | Orders | TB3 | Staff deny marking an order paid in cash; nothing records who did it | No audit log | L2 x I2 = 4 Low | Log staff actions with user and time. Verify: action appears in the log |
| T5 (D) | Ordering service | TB1, F1 | A script places thousands of unpaid orders before lunch | No rate limit | L2 x I3 = 6 Medium | Limit unpaid orders per student. Verify: the 6th unpaid order is refused |

## 4. Hardening checklist (top of the list)

| # | Control | Risks | Verify by | Expected result | Effort |
|---|---|---|---|---|---|
| 1 | Check payment callback signatures | T1 | Post an unsigned callback to a local copy | 401, order stays unpaid | Small |
| 2 | Role check on staff routes | T2 | Call a staff route as a student | 403 | Small |
| 3 | Ownership check on orders | T3 | Open another student's order ID | 404 | Small |

Notice what makes it useful: every threat has evidence, every rating has a reason, and every control has a check
anyone can repeat.
