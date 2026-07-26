# ALU WALLA — Operations System & Mobile App

> **Document Version:** 1.0.0  
> **Target Network:** 100 Stalls + 1 Central DC  
> **Tech Stack:** Flutter 3.x (Dart), Offline-First Architecture  

---

## 1. Executive Summary & Objective

**Alu Walla** is a rapidly growing fast-food enterprise operating a network of 100 micro-stalls specializing in straight-cut fried chips. To eliminate inventory leakage, track shrinkage during food preparation, and optimize supply chain distribution, we require a multi-role cross-platform mobile application developed in Flutter.

The system connects three distinct operational tiers: 
1. Farm Procurement
2. Centralized Processing & Distribution Center (DC)
3. 100 Street-level Stalls

### Core Development Goal
Create an offline-first, highly responsive Flutter mobile app with role-based access control (RBAC) that tracks precise potato yields ($g/kg$), oil usage metrics, and daily stall-level reconciliation.

---

## 2. High-Level Operations Workflow

```text
[ Farm Procurement ] 
       │
       ▼
[ DC Inward: Raw Weight (g/kg) ] ──► (Wash & Cut Process) ──► [ DC Outward: Cut Weight (g/kg) ]
                                                                        │
                                                               (Calculates Loss %)
                                                                        ▼
[ Stall Demand Board ] ◄── [ Stall Received Stock ] ◄── [ POS Sales (Grams deducted) ] 
                                                                        │
                                                        [ EOD Cash & Oil Audit ]