# Fresh Fruits - Flutter Product Catalog

## Project Overview

Fresh Fruits is a Flutter mobile application developed
as part of the Mobile Application Development course.

The application integrates with the DummyJSON REST API
to display product categories, browse products, search
for products, view product details, and manage a local
shopping cart.

## Features

- Fetch and display categories from the REST API.
- Browse products by category.
- Display products using ListView and GridView.
- Product pagination using limit and skip.
- Product search with a 500 ms debounce.
- Product details with an image gallery.
- Display prices, discounts, ratings, and stock status.
- Add and remove products from the shopping cart.
- Update quantities and calculate the cart total.
- Loading, empty, and error states with retry support.

## Architecture

The project follows MVVM and Clean Architecture
principles to separate UI, business logic, and data access.

- Model: Represents and parses API data.
- View: Displays the user interface.
- ViewModel: Handles data and application logic.
- Repository: Handles data access.
- Service: Manages API requests and navigation.

State management is implemented using StatefulWidget
and setState.

GetIt is used for dependency injection.

## Project Structure

```text
lib/
├── constants/
├── models/
├── repository/
├── screens/
├── service/
├── utils/
├── view_models/
├── widgets/
└── main.dart
```

## Technologies and Packages

- Flutter
- Dart
- REST API
- HTTP
- GetIt
- MVVM
- Clean Architecture
- setState
- JSON Parsing

## API Endpoints

Base URL: https://dummyjson.com

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /products/categories | Get all categories |
| GET | /products | Get products |
| GET | /products/category/{slug} | Get products by category |
| GET | /products/search?q= | Search products |
| GET | /products/{id} | Get product details |

## Getting Started

1. Clone or download the repository.
2. Open the project in Android Studio or VS Code.
3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Notes

- The shopping cart is stored locally in application memory.
- No database or API requests are required for the cart.
- Authentication and checkout backend services are
  outside the scope of this assignment.

## Course

Mobile Application Development

This project was developed for educational purposes.