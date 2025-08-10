# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

LillyPop is a SwiftUI-based game application for iOS, macOS, and visionOS. It implements a tile-based strategy game with character placement mechanics and combat resolution systems.

## Build and Development Commands

### Building the Project
- Open `LillyPop.xcodeproj` in Xcode
- Build: `Cmd+B` or Product → Build
- Run: `Cmd+R` or Product → Run

### Testing
- Run Tests: `Cmd+U` or Product → Test  
- Unit tests are located in `LillyPopTests/`
- UI tests are located in `LillyPopUITests/`
- Uses Swift Testing framework (`import Testing`)

### Supported Platforms
- iOS 18.2+
- macOS 14.0+
- visionOS 2.2+

## Architecture

### Core Game Architecture
The game follows an MVVM pattern with event-driven gameplay:

- **LPGameVM**: Main game view model managing game state, turn system, and event handling
- **LPGameBoardVM**: Manages grid state and tile operations using cache-based optimization
- **LPGameBoardModel**: Data model for the game board with configurable dimensions

### Game Logic Components
- **LPOccupant**: Represents characters with identity, health, and level-based dice rolling
- **LPIdentity**: Five character types (kitty, yavno, bully, nerd, jock) with tolerance relationships
- **LPGameTurn**: Captures game state snapshots for history and replay
- **Combat System**: Dice-based (d20) conflict resolution between occupants

### UI Structure
- **ContentView**: Currently shows placeholder SwiftData content (likely will be replaced with game UI)
- **LPConsoleView**: Game logging console with scrollable text output
- **Event System**: Tap-based interaction with grid coordinates (`LPGridPoint`)

### Logging System
- **GameLogger**: Observable object implementing `HasLogs` and `CanLog` protocols
- **HasLogs/CanLog**: Protocol-based logging with visibility levels (display, log, error)
- Console view displays filtered logs in real-time

### Key Files
- `LillyPop/LPGame/`: Game logic and view models
- `LillyPop/LPGameBoard/`: Board management and data models  
- `LillyPop/Console/`: Logging and debug console
- `LillyPop/LPOccupant.swift`: Character definitions and combat mechanics
- `LillyPop/LPGameTurn.swift`: Turn management and history

### Data Management
- Uses SwiftData for persistence (currently only for placeholder `Item` model)
- Game state managed in-memory through view models
- Board state cached and synchronized between model and cache layers

## Development Notes

- Default board dimensions: 4x3 grid
- Dice system uses 20-sided dice for combat resolution
- Taps are locked during async operations to prevent race conditions
- Grid coordinates use `LPGridPoint` with x,y integer values
- Character spawning and action resolution systems are partially implemented