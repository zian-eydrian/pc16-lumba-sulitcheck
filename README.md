# SulitCheck – Compare Prices. Save More. Shop Smarter.

SulitCheck is a Flutter-based Android application that helps Filipino shoppers compare product prices from different stores, identify the cheapest option, and calculate potential savings.

## 1. App Name and One-Line Description

**App Name:** SulitCheck

**Description:** A shopping price comparison application that helps consumers find affordable products by comparing prices across different stores.

## 2. Target User and Problem

**Target Users:**
- Filipino consumers and everyday shoppers.
- Students managing limited budgets.
- Families looking for affordable grocery products.
- Individuals who want to compare prices before purchasing.

**Problem:**

Consumers often need to visit different stores or check multiple sources to find the best price for the same product. This can take time and make it difficult to determine which store offers the most affordable option.

**Solution:**

SulitCheck provides a convenient way to record product prices, compare store prices, identify the cheapest option, and calculate potential savings in one mobile application.

## 3. Features

The following are the main features of SulitCheck.

| Feature | Status |
|---|---|
| Add product information | Done |
| View product list | Done |
| Edit product information | Done |
| Delete products | Done |
| Predefined product categories | Done |
| Search and filter products | Done |
| Add prices from different stores | Done |
| Compare two or more store prices | Done |
| Identify the cheapest store | Done |
| Calculate potential savings | Done |
| Save comparison records | Implemented; persistence testing pending |
| View comparison history | Done |
| Dynamic dashboard statistics | Done |
| Local product and history storage | Implemented; product persistence tested |
| Loading screen and animation | Done |

**Product Categories:**

- Groceries
- Snacks
- Beverages
- Household
- Personal Care
- Cleaning Supplies
- Dairy
- Frozen Foods
- School Supplies
- Electronics
- Other

**Sample Filipino Products:**

- Piattos Cheese
- Lucky Me! Pancit Canton
- Oishi Prawn Crackers
- Bear Brand Milk
- Surf Detergent
- 555 Tuna

The displayed sample prices are for demonstration purposes and are not verified current retail prices.

## 4. Screenshots of Every Screen

The following screenshots document the main SulitCheck application screens.

Save the screenshots inside the `screenshots/` folder using these filenames.

| Screen | Screenshot filename |
|---|---|
| Loading Screen | `loading-screen.png` |
| Home Dashboard | `home-screen.png` |
| Product List | `products-screen.png` |
| Add/Edit Product | `add-edit-product-screen.png` |
| Price Comparison | `compare-screen.png` |
| Shopping History | `history-screen.png` |

Insert the screenshots below:

### Loading Screen

![SulitCheck Loading Screen](screenshots/loading-screen.png)

### Home Dashboard

![SulitCheck Home Dashboard](screenshots/home-screen.png)

### Product List

![SulitCheck Product List](screenshots/products-screen.png)

### Add/Edit Product

![SulitCheck Add Edit Product](screenshots/add-edit-product-screen.png)

### Price Comparison

![SulitCheck Price Comparison](screenshots/compare-screen.png)

### Shopping History

![SulitCheck Shopping History](screenshots/history-screen.png)

## 5. How to Run

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or Android SDK
- Visual Studio Code
- Git
- Android emulator or Android device

### Development Environment

| Tool | Version |
|---|---|
| Flutter | 3.50.3 |
| Dart | 3.14.3 |
| Platform | Android |
| Programming Language | Dart |

### Installation Instructions

**Step 1: Clone the repository**

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

**Step 2: Enter the project directory**

```bash
cd sulitcheck
```

**Step 3: Install dependencies**

```bash
flutter pub get
```

**Step 4: Check the Flutter environment**

```bash
flutter doctor
```

**Step 5: Run the application**

```bash
flutter run
```

### Testing Commands

Format the source code:

```bash
dart format .
```

Analyze the application:

```bash
flutter analyze
```

Run the widget tests:

```bash
flutter test
```

## 6. Folder Structure

```text
sulitcheck/
│
├── assets/
│   └── images/
│
├── lib/
│   ├── data/
│   │   ├── sample_data.dart
│   │   └── storage_service.dart
│   │
│   ├── models/
│   │   ├── product.dart
│   │   ├── store_price.dart
│   │   └── comparison_record.dart
│   │
│   ├── screens/
│   │   ├── loading_screen.dart
│   │   ├── home_screen.dart
│   │   ├── products_screen.dart
│   │   ├── add_edit_product_screen.dart
│   │   ├── compare_screen.dart
│   │   └── history_screen.dart
│   │
│   ├── theme/
│   │   └── app_theme.dart
│   │
│   ├── widgets/
│   │   ├── product_card.dart
│   │   ├── price_comparison_card.dart
│   │   └── summary_card.dart
│   │
│   └── main.dart
│
├── screenshots/
├── test/
├── android/
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
└── README.md
```

**Folder descriptions:**

- `assets/` – Contains local images and other application resources.
- `assets/images/` – Stores Filipino product pictures used in the application.
- `lib/data/` – Contains sample application data and local storage services.
- `lib/models/` – Defines product, store price, and comparison data models.
- `lib/screens/` – Contains the different application screens.
- `lib/theme/` – Contains centralized application styling and colors.
- `lib/widgets/` – Contains reusable interface components.
- `test/` – Contains Flutter widget and application tests.
- `android/` – Contains Android-specific project configuration.
- `screenshots/` – Contains application screenshots for project documentation.

## 7. Known Issues or Limitations

- Product prices are entered manually and are not automatically retrieved from store websites.
- Demonstration prices are illustrative and may differ from actual store prices.
- The application currently uses local device storage rather than a cloud database.
- Product and comparison information is not synchronized between different devices.
- Internet-based price updates are not currently implemented.
- Comparison-history persistence should be verified through a complete application restart.
- The application currently focuses on Android devices.

## 8. Credits

**Development:**
- Developer: Adrian Lumba
- Programming Language: Dart
- Framework: Flutter

**Packages and Tools:**
- Flutter and Dart SDK
- SharedPreferences for local data storage
- Material Design icons and interface components
- Material UI package included in the project dependencies

**Product Images:**

Local Filipino product images are included for demonstration purposes. Their original sources or generation method should be credited according to the actual image files used in the project.

**Development Tools:**
- Visual Studio Code
- Android Studio
- Git
- GitHub

---

**Project Developer:** Adrian Lumba  
**Section:** BSIT 3.6  
**Arrangement:** Individual  
**Project:** PC16 – SulitCheck

*SulitCheck – Compare Prices. Save More. Shop Smarter.*