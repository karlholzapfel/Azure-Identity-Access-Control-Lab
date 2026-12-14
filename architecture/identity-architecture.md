# Northstar Identity Architecture

```mermaid
flowchart TD
    U1["ns-soc01"]
    U2["ns-secadmin01"]
    U3["ns-finance01"]
    U4["ns-infra01"]
    U5["ns-auditor01"]

    G1["SG-Northstar-SOC-Analysts"]
    G2["SG-Northstar-Security-Admins"]
    G3["SG-Northstar-Finance-Analysts"]
    G4["SG-Northstar-Infrastructure-Admins"]
    G5["SG-Northstar-Auditors"]

    R1["rg-northstar-security"]
    R2["rg-northstar-infrastructure"]
    R3["rg-northstar-finance"]

    A1["Admin-01"]
    S1["Azure Subscription"]
    T1["Entra Directory"]

    U1 -->|Member of| G1
    U2 -->|Member of| G2
    U3 -->|Member of| G3
    U4 -->|Member of| G4
    U5 -->|Member of| G5

    G1 -->|Read-only access| R1

    G2 -->|Management access| R1
    G2 -->|Read-only access| R2

    G3 -->|Read-only access| R3

    G4 -->|Management access| R2

    G5 -->|Read-only access| R1
    G5 -->|Read-only access| R2
    G5 -->|Read-only access| R3

    A1 -->|Owner - Verified| S1
    A1 -.->|Directory privileges unverified| T1

    S1 -->|Contains| R1
    S1 -->|Contains| R2
    S1 -->|Contains| R3
```
