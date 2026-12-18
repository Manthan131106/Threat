# STRIDE cheat sheet

STRIDE is a checklist of six kinds of threat. Walk through your diagram one element at a time and ask the questions
for each letter that applies. The examples use **Shelfwise**, a fictional library book-reservation app, so they do not
give away answers for the portal.

| Letter | Threat | The property it breaks | Ask yourself | Shelfwise example | Typical controls |
|---|---|---|---|---|---|
| **S** | Spoofing | Authenticity: you know who you deal with | Can someone pretend to be a user, a server or a service? | A guessed librarian password opens the admin screen | Strong passwords, MFA, rate limits, signed webhooks, mutual TLS |
| **T** | Tampering | Integrity: data is only changed by the right people | Can data be changed in transit, in storage or in a request? | A student edits the due date in a request and the server trusts it | Server-side checks, HTTPS, signatures, least-privilege database users |
| **R** | Repudiation | Accountability: actions can be traced | Could someone deny doing something because nothing recorded it? | Nobody can tell who deleted 200 reservations | Audit logs with who, what, when; logs the actor cannot edit |
| **I** | Information disclosure | Confidentiality: only the right people see data | Can data leak through errors, listings, backups, logs or other users' IDs? | Changing `/loans/1041` to `/loans/1042` shows another reader's loans | Access checks on every object, encryption, no debug output, private storage |
| **D** | Denial of service | Availability: it works when needed | Can someone slow it down, fill it up or lock people out? | Uploading 2 GB files fills the disk during exam week | Size limits, rate limits, quotas, monitoring, tested restores |
| **E** | Elevation of privilege | Authorization: people only do what their role allows | Can a user become an admin, or a process escape its box? | A reader account calls the librarian-only API and it works | Role checks on the server, least privilege, sandboxing, patched software |

## Which letters apply where (STRIDE per element)

| Diagram element | S | T | R | I | D | E |
|---|---|---|---|---|---|---|
| External entity (user, outside service) | yes | | yes | | | |
| Process (web server, API, job) | yes | yes | yes | yes | yes | yes |
| Data store (database, folder, bucket, log) | | yes | if it is a log | yes | yes | |
| Data flow (an arrow) | | yes | | yes | yes | |

A threat often sits on a **trust boundary**: the place where data moves from something less trusted to something more
trusted (the internet to your server, your server to a third party, a student area to an admin area).

## Writing a threat well

Weak: "Hackers could attack the database."

Strong: "Anyone on the internet can reach PostgreSQL on port 5432 (ufw rule 5 and the compose file publish it), and the
password is in the compose file. With that password they can read and change every student record (T, I).
Likelihood 4, impact 5."

A strong threat names **who**, **how**, **which asset**, **the precondition**, and **the evidence**.
