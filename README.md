# 🌍 Multi-API iOS App (UIKit + MVVM + Async/Await)

An iOS application built using **UIKit (Programmatic UI)** and **MVVM architecture** that integrates multiple public APIs and displays data in dedicated screens.

---

## 🚀 Features

The app contains separate screens for:

- 📝 Posts  
- 💱 Exchange Rates  
- 🌎 Countries  
- 👤 Users  
- ✅ Todos  
- ₿ Crypto Prices  

Each feature has:

- Its own ViewController  
- Its own ViewModel  
- Custom UITableViewCell  
- Async/Await networking  
- Clean separation of concerns  

---

## 🏗 Architecture

This project follows **MVVM (Model–View–ViewModel)** with:

HomeVC
├── PostsViewController → PostsViewModel
├── ExchangeRatesViewController → ExchangeRatesViewModel
├── CountriesViewController → CountriesViewModel
├── UsersViewController → UsersViewModel
├── TodosViewController → TodosViewModel
└── CryptoViewController → CryptoViewModel


### Key Principles:
- Single Responsibility per ViewModel
- No giant switch statements
- Programmatic UI (No Storyboard)
- Async/Await Networking
- Reusable NetworkManager

---

## 🌐 APIs Used

| Feature | API |
|----------|------|
| Posts | https://jsonplaceholder.typicode.com/posts |
| Users | https://jsonplaceholder.typicode.com/users |
| Todos | https://jsonplaceholder.typicode.com/todos |
| Countries | https://restcountries.com/v3.1/all |
| Exchange Rates | https://api.exchangerate.host/latest?base=USD |
| Crypto | https://api.coingecko.com/api/v3/simple/price |

---

## ⚠️ Important Note About Exchange Rates

The exchange rate API (`exchangerate.host`) may:

- Return inconsistent responses
- Require specific headers
- Occasionally return HTTP 400 errors
- Provide data that may not reflect real-time market values

Due to public API limitations, exchange rate values may not always be accurate or up-to-date.

For production-level apps, a paid or authenticated financial API is recommended.

---

## 🛠 Technologies Used

- Swift
- UIKit
- MVVM Architecture
- Async/Await
- URLSession
- AutoLayout
- Programmatic UI
- Custom UITableViewCells

---

## 📱 UI

- Fully programmatic layout
- Clean vertical button stack on Home screen
- Dedicated screen per feature
- Dynamic table view cells
- AutoLayout-based responsive design

---

## 🧠 Learning Outcomes

This project demonstrates:

- Clean MVVM implementation
- Async/Await networking
- Safe optional handling
- API error debugging
- Custom cell layout constraints
- Real-world API inconsistency handling
- Separation of concerns in UIKit

---

## 📂 Project Structure

📦 MultiAPIApp

┣ 📂 ViewControllers

┣ 📂 ViewModels

┣ 📂 Models

┣ 📂 Cells

┣ 📂 Networking

┗ 📄 HomeVC.swift


---

## 🔮 Future Improvements

- Pull to refresh
- Search functionality
- Pagination for posts
- Diffable DataSource
- Loading indicators
- Error state UI
- Dependency injection
- Unit testing ViewModels

---

## 👨‍💻 Author

Built as a learning project to practice:

- Scalable iOS architecture
- Public API integration
- Clean UIKit design patterns

---

<img width="300" height="700" alt="Simulator Screenshot - iPhone 17 Pro - 2026-02-13 at 13 39 25" src="https://github.com/user-attachments/assets/aa1007d0-9441-4853-81e0-88397f0b73c8" />
