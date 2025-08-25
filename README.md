# My First Flutter App  

A simple Flutter e-commerce demo app showcasing **products listing, cart management, and hot offers**.  
This project was built as a learning exercise to practice Flutter widgets, state management, and app architecture.  

---

##  Features  
-  **Product Listing** – Browse through available products with images, names, and descriptions.  
-  **Hot Offers** – Randomly selected products appear in the “Hot Offers” section.  
-  **Add to Cart** – Add products to your cart with quantity control (increment/decrement).  
-  **Remove from Cart** – Swipe to delete items from the cart.  
-  **Cart Summary** – See total price update automatically.  
-  **Clean UI** – Material Design with `AppBar`, `BottomAppBar`, and interactive dialogs.  

---

##  Tech Stack  
- **Flutter** (Dart)  
- **Provider** for state management  
- **flutter_slidable** for swipe-to-delete functionality  

---

##  Getting Started  

### Prerequisites  
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed  
- An IDE like Android Studio, VS Code, or IntelliJ  

### Installation  

1. Clone the repository  
   ```bash
   git clone https://github.com/<your-username>/<repo-name>.git
   cd <repo-name>

2. Install dependencies
    ```bash
    flutter pub get

3. Run the app
    ```bash
    flutter run


### Project Structure

lib/
│
├── main.dart                # Entry point of the app
│
├── pages/                   # Screens of the app
│   ├── home_page.dart
│   ├── signup_page.dart
│   └── cart_details.dart
│
├── providers/               # State management
│   └── cart_provider.dart
│
├── models/                  # Data models
│   └── product.dart
│
└── widgets/                 # Reusable UI components



### Notes
- Currently, the app does not support localization. (Planned for the future: Arabic & English via .arb files and intl package.)

- The focus is on Flutter basics: navigation, forms, cart logic, and clean UI.


### Future Work
- Add Arabic language support with localization
- Add checkout flow with payment integration
- Use a backend API to fetch products dynamically instead of hardcoded lists
- Add push notifications for offers


### Author
Nour Nader

- Github: https://github.com/Nour1512
- LinkedIn: https://www.linkedin.com/in/nour-nader-19bb24256