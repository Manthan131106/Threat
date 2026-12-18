# Task 1 checklist: threat model and secure configuration

## Understand the system

- [x] Read portal-overview.md and every file in config/
- [x] Listed assets with owners and sensitivity (Assets sheet)

## Diagram

- [x] All elements and numbered flows, including the third parties and SSH
- [x] Trust boundaries drawn and numbered (TB1, TB2, ...)
- [x] Entry points marked; legend and date; PNG or SVG plus the source file

## Threats and risks

- [x] At least 12 threats in the risk register, covering all six STRIDE letters
- [x] Every threat has a precondition, the existing control and evidence (file and line)
- [x] Likelihood and impact from the Scales sheet, with a reason for each rating
- [x] No more than a handful rated Critical, and each one deserves it

## Hardening plan

- [x] The top risks turned into concrete changes (setting, file, value)
- [x] A verification step for every change, with the expected result
- [x] Ordered by risk first, then effort; fits one developer before exams

## Submit

- [x] Threat model document exported to PDF
- [x] Risk register (xlsx or Google Sheet) and the diagram
- [x] No real names, passwords or personal data
- [x] One public or view-only link (`https://github.com/Manthan131106/Threat`)
