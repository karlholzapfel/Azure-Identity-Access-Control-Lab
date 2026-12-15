# Northstar Identity Architecture

```mermaid
flowchart TD
    U1["ns-soc01"]
    G1["SG-Northstar-SOC-Analysts"]
    R1["rg-northstar-security"]

    U1 -->|Member of| G1
    G1 -->|Read access| R1
```


```mermaid
flowchart TD
    U2["ns-secadmin01"]
    G2["SG-Northstar-Security-Admins"]
    R1["rg-northstar-security"]
    R21["rg-northstar-infrastructure"]

    U2 -->|Member of| G2
    G1 -->|Management access| R1
    G1 -->|Read-only access| R2
```


```mermaid
flowchart TD
    U3["ns-finance01"]
    G3["SG-Northstar-Finance-Analysts"]
    R3["rg-northstar-finance"]

    U3 -->|Member of| G3
    G3 -->|Read-only access| R3
```


```mermaid
flowchart TD
    U4["ns-infra01"]
    G4["SG-Northstar-Infrastructure-Admins"]
    R2["rg-northstar-infrastructure"]

    U4 -->|Member of| G4
    G4 -->|Management access| R2
```


```mermaid
flowchart TD
    U5["ns-auditor01"]
    G5["SG-Northstar-Auditors"]
    R2["rg-northstar-infrastructure"]
    R3["rg-northstar-finance"]
    R1["rg-northstar-security"]
    
    U5 -->|Member of| G5
    G5 -->|Read-only access| R1
    G5 -->|Read-only access| R2
    G5 -->|Read-only access| R3
```