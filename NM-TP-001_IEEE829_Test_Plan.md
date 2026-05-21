# NM-TP-001: IEEE 829 Test Plan - NullpoMino

**Version:** 1.0  
**Date:** 2026-05-21  
**Project:** NullpoMino Game Testing Project

## 1. Introduction
This document defines the testing strategy for NullpoMino, an open-source action puzzle game. The goal is to verify core gameplay, configuration, and stability.

## 2. Test Items
- NullpoMino Core Engine
- UI Frontends (Swing, Slick, SDL)
- Game Modes (20+ modes)
- Rule Sets (Standard, Classic, etc.)
- Tools (Rule Editor, Sequencer)

## 3. Features to be Tested
- Piece movement and rotation
- Collision detection
- Line clearing and scoring
- Game mode specific logic
- Input configuration persistence
- NetPlay connectivity (Local)

## 4. Features Not to be Tested
- Large-scale internet netplay (Infrastructure limited)
- Full controller support (Hardware limited)
- Exhaustive testing on all OS/Java version combinations

## 5. Test Approach
A hybrid approach of Manual Black-Box testing and Automated Unit/Integration testing will be used.
- **Manual:** Functional, Usability, Boundary, Exploratory.
- **Automated:** JUnit for logic classes.

## 6. Item Pass/Fail Criteria
- **Pass:** Feature behaves according to documentation/expected game rules.
- **Fail:** Crash, freeze, or incorrect gameplay logic.

## 7. Suspension/Resumption
- **Suspend:** Major build failure or game-breaking crash in core engine.
- **Resume:** Fix applied or workaround documented.

## 8. Test Deliverables
- NM-TP-001 IEEE 829 Test Plan (This document)
- NullpoMino_TestCases.csv (200 Test Cases)
- TESTING_GUIDE.md (Instructions)

## 9. Environmental Needs
- JDK 11+
- Maven 3.x
- Windows 10/11 environment

## 10. Risks and Contingencies
- **Risk:** Build failure on specific Java versions. **Mitigation:** Use JDK 11 as baseline.
- **Risk:** NetPlay bugs. **Mitigation:** Document as Beta feature and focus on local testing.

---
*Authorized by: Group 11*
