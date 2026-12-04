# ESVRO — Day 1 Development Log

## Learning Objective
Understand the ESVRO project structure, establish both Flutter applications, configure Git, and prepare the development environment for building ESVRO Snap.

**Date:** 4 December 2026  
**Day:** 01 / Development Foundation  
**Status:** COMPLETED

---

## 1. Project Overview

ESVRO is a business operating system developed by NYXARA.

Its purpose is to simplify business operations through accessible, reliable and intelligent software.

### Applications

| Application | Purpose | Target Platforms |
|---|---|---|
| ESVRO Snap | Shopkeeper application | Android, iOS, Windows |
| ESVRO Ledger | Accountant application | Windows, Linux |

### Development Priority

1. Complete ESVRO Snap.
2. Test all Snap features.
3. Fix bugs and verify data reliability.
4. Begin ESVRO Ledger only after Snap is complete.

---

## 2. Project Directory Structure

Established the following root structure:

```text
ESVRO/
│
├── apps/
│   ├── esvro_snap/
│   └── esvro_ledger/
│
├── shared/
│   └── data_contracts/
│
├── docs/
│   ├── architecture/
│   ├── product/
│   └── development/
│
├── README.md
├── .gitignore
└── .gitattributes