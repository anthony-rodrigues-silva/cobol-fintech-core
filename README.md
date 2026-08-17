# 🚀 FinTech Core Micro-Ledger in Modern COBOL

[![COBOL](https://img.shields.io/badge/Language-COBOL%2085%20%2F%202002-blue.svg)](https://gnu-cobol.sourceforge.io/)
[![Compiler](https://img.shields.io/badge/Compiler-GnuCOBOL%203.x-green.svg)](https://sourceforge.net/projects/gnucobol/)
[![Architecture](https://img.shields.io/badge/Architecture-Modular%20Micro--Ledger-orange.svg)](#system-architecture)
[![License](https://img.shields.io/badge/License-MIT-brightgreen.svg)](#license)

A high-reliability, modular core banking ledger developed in **COBOL** to demonstrate modern software engineering practices, clean architecture, and decoupled module communication in enterprise mainframe and legacy systems.

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Key Features](#-key-features)
- [System Architecture](#-system-architecture)
- [Project Structure](#-project-structure)
- [Module Detailed Explanation](#-module-detailed-explanation)
- [Prerequisites & Installation](#-prerequisites--installation)
- [Building & Running](#-building--running)
- [Usage Example](#-usage-example)
- [Software Engineering Highlights](#-software-engineering-highlights)
- [LinkedIn Post Template](#-linkedin-post-template)
- [License](#-license)

---

## 💡 Overview

COBOL powers over 70% of global financial transactions and critical banking infrastructures worldwide. **FinTech Core Micro-Ledger** brings modern software engineering design principles — such as Single Responsibility Principle (SRP), modular coupling, and automated audit logging — into a lightweight COBOL application.

This project refutes the myth that COBOL is monolithic or unmaintainable, showing how structured COBOL code can be clean, testable, and robust.

---

## ✨ Key Features

- **Modular Architecture**: Decoupled program modules (`MAIN`, `TRANSACT`, `AUDITLOG`) linked dynamically or statically via `CALL ... USING`.
- **Business Rule Engine**: Dedicated transaction validator verifying negative/zero values, balance checks, and code outputs.
- **Audit Logging**: Sequential append-only persistent logging (`audit.log`) for full financial traceability and compliance.
- **Interactive CLI**: Menu-driven text interface for user operations (Balance Inquiry, Debits/Credits, Exit).
- **Error Handling System**: Standardized 2-character result codes (`00` Success, `01` Invalid Amount, `02` Insufficient Funds).

---

## 🏗️ System Architecture

```text
                      +-------------------------+
                      |      Terminal / UI      |
                      +------------+------------+
                                   |
                                   v
                      +-------------------------+
                      |        MAIN.CBL         |
                      |   (CLI Orchestrator)    |
                      +------------+------------+
                                   |
                                   | CALL 'TRANSACT' USING ...
                                   v
                      +-------------------------+
                      |      TRANSACT.CBL       |
                      |  (Business Rules Engine)|
                      +------------+------------+
                                   |
                                   | CALL 'AUDITLOG' USING ...
                                   v
                      +-------------------------+
                      |      AUDITLOG.CBL       |
                      |  (Audit Persistence)    |
                      +------------+------------+
                                   |
                                   v
                      +-------------------------+
                      |        audit.log        |
                      |   (Flat File Ledger)    |
                      +-------------------------+
```

---

## 📁 Project Structure

```text
.
├── MAIN.CBL        # Entry point: Handles CLI interaction & navigation loop
├── TRANSACT.CBL    # Core ledger domain: Validates & applies debit/credit logic
├── AUDITLOG.CBL    # Persistence layer: Writes audit record into 'audit.log'
├── build.sh        # Automated compilation shell script using GnuCOBOL
└── README.md       # Project documentation
```

---

## 🧩 Module Detailed Explanation

### 1. `MAIN.CBL` (Presentation Layer)
- Serves as the user interface orchestrator.
- Prompts for account IDs and transaction amounts.
- Delegates business processing to `TRANSACT` via parameter passing in `WORKING-STORAGE`.

### 2. `TRANSACT.CBL` (Business / Domain Layer)
- Receives account ID, transaction amount, current balance, and result code through the `LINKAGE SECTION`.
- Performs validation checks:
  - `LK-AMOUNT <= 0`: Returns result code `'01'` (Invalid Amount).
  - `LK-AMOUNT > LK-BALANCE`: Returns result code `'02'` (Insufficient Balance).
  - Valid transaction: Deducts amount, updates balance, formats audit string, and invokes `AUDITLOG`.

### 3. `AUDITLOG.CBL` (Data Access Layer)
- Accepts formatted log strings through the `LINKAGE SECTION`.
- Opens `audit.log` in `EXTEND` mode (append mode).
- Writes record into line sequential storage for immutable event trail.

---

## ⚙️ Prerequisites & Installation

To compile and run this project, you need **GnuCOBOL** (formerly OpenCOBOL) installed on your operating system.

### Ubuntu / Debian Linux
```bash
sudo apt update
sudo apt install -y gnucobol
```

### macOS (via Homebrew)
```bash
brew install gnu-cobol
```

### Windows (via WSL)
Running inside **WSL (Windows Subsystem for Linux)** is recommended:
```bash
sudo apt update && sudo apt install -y gnucobol
```

Verify installation:
```bash
cobc -V
```

---

## 🚀 Building & Running

1. **Clone the Repository**
   ```bash
   git clone https://github.com/your-username/fintech-cobol-microledger.git
   cd fintech-cobol-microledger
   ```

2. **Grant Execution Permissions to Build Script**
   ```bash
   chmod +x build.sh
   ```

3. **Compile the Project**
   ```bash
   ./build.sh
   ```

4. **Execute the Application**
   ```bash
   ./fintech_core
   ```

---

## 🖥️ Usage Example

```text
========================================
   REVOLUTIONARY COBOL FINTECH CORE     
========================================
1. Consultar Saldo
2. Processar Transacao
3. Sair
Escolha uma opcao: 1
Saldo Atual: R$ 0001500.00

========================================
   REVOLUTIONARY COBOL FINTECH CORE     
========================================
1. Consultar Saldo
2. Processar Transacao
3. Sair
Escolha uma opcao: 2
Informe o ID da Conta (6 digitos): 123456
Informe o Valor da Transacao: 0025000
Transacao aprovada com sucesso!
Novo Saldo: R$ 0001250.00
```

### Generated Audit File (`audit.log`)
```text
CONTA: 123456 | VALOR: 0025000 | SALDO NOVO: 000125000
```

---

## 🛠️ Software Engineering Highlights

| Concept | COBOL Implementation |
| :--- | :--- |
| **Separation of Concerns** | Isolated modules (`MAIN`, `TRANSACT`, `AUDITLOG`) |
| **Interface Definition** | `LINKAGE SECTION` acts as input/output data contract |
| **Immutability & Traceability** | Append-only sequential file logging (`OPEN EXTEND`) |
| **Error Handling Pattern** | Return codes mapped in `EVALUATE` structures |
| **Portability** | Standard COBOL 85/2002 standard compliant |

---

## 📱 LinkedIn Post Template

Looking to showcase this project on LinkedIn? Copy and customize the template below:

> 🚀 **Who said COBOL is a thing of the past?**
>
> I just built a modular **Core Banking Micro-Ledger** using **GnuCOBOL** to demonstrate how clean architecture and modern software engineering principles apply to high-criticality legacy languages.
>
> 📌 **Key Architectural Highlights:**
> - **Separation of Concerns**: Isolated programs for Presentation (CLI), Domain (Business Rules), and Persistence (Audit Logging).
> - **Inter-Program Communication**: Seamless parameter passing via the `LINKAGE SECTION` (`CALL ... USING`).
> - **Auditability**: Immutable, append-only transaction log (`LINE SEQUENTIAL`).
> - **Explicit Error Codes**: Structured status code handling for reliable flow control.
>
> Languages evolve, but solid engineering fundamentals remain timeless! 💻🔥
>
> 📂 Check out the code repository: [Link to your GitHub repo]
>
> #COBOL #SoftwareEngineering #Mainframe #Fintech #Backend #GnuCOBOL #CleanCode #Programming #CoreBanking

---

## 📄 License

This project is licensed under the MIT License.
