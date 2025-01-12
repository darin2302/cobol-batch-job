# COBOL Batch Job - Employee Salary Processor

## Overview
This is a simple COBOL batch job project for learning mainframe development concepts. The program reads employee records from an input file, processes salary information by calculating annual salaries, and generates an output report.

## Input Record Format
Fixed-length records (34 characters):
- Employee ID: 5 characters
- Employee Name: 20 characters  
- Monthly Salary: 9 digits (with 2 decimal places)

Example: `00001JOHN SMITH         003500.00`

## Output Record Format
Fixed-length records (44 characters):
- Employee ID: 5 characters
- Employee Name: 20 characters
- Monthly Salary: 9 digits (with 2 decimal places)
- Annual Salary: 9 digits (with 2 decimal places)

Example: `00001JOHN SMITH         003500.0042000.00`

## Local Testing (GnuCOBOL)

### Prerequisites
- Install GnuCOBOL for local testing

### Quick Start
**Using the startup script**
```bash
# Windows (PowerShell)
.\run.ps1
```

**Manual compilation:**
```bash
cobc -x -free -Wall -o employee src/EMPLOYEE.cbl
./employee
```