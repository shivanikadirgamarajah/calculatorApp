# Calculator App

A modern, feature-rich calculator application built with Flutter. Simple, fast, and beautifully designed for everyday calculations.

## Features

**Core Features**
- Basic arithmetic operations (addition, subtraction, multiplication, division)
- Clean and intuitive user interface
- Real-time calculation display
- Dark theme with modern gradient design

**Additional Features**
- **Clear Button (C)** - Reset the calculator and start fresh
- **Backspace Button (⌫)** - Delete the last digit you entered
- **Decimal Support** - Perform calculations with decimal numbers
- **Smart Decimal Display** - Decimals only show in results when needed (e.g., 10 ÷ 4 = 2.5, not 2.5000)
- **Full Expression Display** - See the complete calculation as you build it (e.g., "9 + 5")

## Getting Started

### Prerequisites
- Flutter SDK installed ([Get Flutter](https://flutter.dev/docs/get-started/install))
- An Android device or emulator connected
- OR an iOS device/simulator (for iOS users)

### Installation

1. **Clone or open the project:**
   ```bash
   cd playstoreproject
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## Usage

### Basic Operations

1. **Addition:** `5 + 3 =` → `8`
2. **Subtraction:** `10 - 4 =` → `6`
3. **Multiplication:** `6 * 7 =` → `42`
4. **Division:** `20 / 4 =` → `5`

### Special Features

- **Clear (C):** Tap to reset the calculator
- **Backspace (⌫):** Remove the last digit
- **Decimal Point (.):** Add decimal numbers (e.g., `3.14`)
- **Equals (=):** Calculate the result of your operation

### Examples

```
9 + 5 = 14
15 - 3 = 12
8 * 6 = 48
10 / 4 = 2.5
```

## Design

The app features:
- **Dark gradient background** for eye comfort
- **Color-coded buttons:**
  -  Red: Clear button
  -  Orange: Operators and equals
  -  Gray: Number buttons
- **Large, easy-to-tap buttons** (70px height)
- **Modern rounded corners** and smooth shadows
- **Clean display area** with large text

## Project Structure

```
lib/
├── main.dart          # Main application file with all calculator logic
```

## Key Files

- **lib/main.dart** - Contains the complete calculator implementation including:
  - `CalculatorApp` - Main app widget
  - `CalculatorHome` - Home screen with calculator UI
  - `_CalculatorHomeState` - State management and calculator logic

## Dependencies

This project uses:
- **Flutter Material Design** - UI components and design system

## Building

### For Android

```bash
flutter build apk
```

### For iOS

```bash
flutter build ios
```

## Troubleshooting

### Device Not Detected
```bash
flutter doctor
```

### Dependencies Issues
```bash
flutter pub get
flutter pub upgrade
```

### Hot Reload Issues
- Press `r` in the terminal (hot reload)
- Press `R` in the terminal (hot restart)

## Technical Details

- **Language:** Dart
- **Framework:** Flutter
- **UI Framework:** Material Design 3
- **Platform Support:** Android, iOS, Web, Windows, macOS, Linux

## Calculator Logic

- Uses double precision for calculations
- Prevents division by zero
- Automatically formats whole number results (removes unnecessary decimals)
- Supports chained operations

## Future Enhancements

Potential features for future versions:
- Scientific calculator mode
- Calculation history
- Different color themes
- Keyboard support
- Custom calculator layouts

## License

This project is open source and available under the MIT License.

## Support

For issues or feature requests, please open an issue on the repository.

---

