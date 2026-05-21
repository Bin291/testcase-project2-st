# NullpoMino Testing Guide

This guide provides instructions for testing the NullpoMino game system, following the IEEE 829 Test Plan.

## 1. Environment Setup

### Prerequisites
- **Java Runtime Environment (JRE):** Version 1.5 or newer (JDK 11+ recommended).
- **Apache Maven:** For building the project from source.
- **Git:** For cloning the repository.

### Build Instructions
1. Clone the repository:
   ```bash
   git clone https://github.com/NullpoMino/NullpoMino.git
   cd NullpoMino
   ```
2. Build with Maven:
   ```bash
   cd nullpomino-parent
   mvn clean package -DskipTests
   ```
3. Locate the build output in `nullpomino-run/target/install/` (or similar depending on your Maven config).

## 2. Running the Game

NullpoMino offers three different frontends:
- **Swing:** Most compatible, no OS-dependent libraries. Run `play_swing.bat` (Windows) or `./play_swing` (Linux).
- **Slick:** OpenGL-based, better graphics. Run `play_slick.bat` (Windows) or `./play_slick` (Linux).
- **SDL:** C-based wrapper, stable for older systems. Run `play_sdl.bat` (Windows) or `./play_sdl` (Linux).

## 3. Testing Scope

The following areas should be tested:
- **Core Gameplay:** Piece movement, rotation (IRS/IHS), line clears, scoring, hold function.
- **Game Modes:** Marathon, Extreme, Line Race, Dig Race, etc.
- **Rulesets:** Standard, Classic, Nintendo-style rules.
- **Configurations:** Keyboard mappings, display settings, audio volume.
- **Multiplayer:** VS-Battle and NetPlay (requires local server).
- **Tools:** Rule Editor, Music List Editor.

## 4. Test Execution

### Manual Testing
Refer to the `NullpoMino_TestCases.csv` file for a detailed list of 200 test cases. These cover:
- **Smoke Testing:** Installation and launch.
- **Functional Testing:** Detailed gameplay mechanics.
- **Boundary Value Analysis:** Board edges and limits.
- **Negative Testing:** Invalid inputs and error handling.
- **Regression Testing:** Setting persistence.

### Automated Testing
Automated tests can be found in the `src/test` directory (if available in the built version). Use Maven to run them:
```bash
mvn test
```

## 5. Reporting
For each test case, record the following:
- **Status:** Pass / Fail / Blocked.
- **Actual Result:** Observation if different from expected.
- **Evidence:** Screenshots or logs for failures.

## 6. Known Issues & Risks
- **NetPlay Stability:** NetPlay is in Beta and may crash on some systems.
- **SDL Support:** SDL version may not work on 64-bit systems.
- **Java Compatibility:** Newer Java versions might require specific flags or minor code adjustments.

---
*Prepared by Gemini CLI for NullpoMino Testing Project.*
