# 2geda Social App

**2geda** is a modern nigeria social networking Flutter application that connects users through posts, people, businesses, and job opportunities. It’s designed with a clean architecture using Bloc for state management, Dio for network communication, and scalable UI with reusable widgets.

---

## 🚀 Features

- 🔍 **Global Search** — Search users, posts, businesses, or jobs with filterable query types.
- 📄 **Authentication** — Register, login, and secure token-based authentication.
- 🧭 **Live Map Tracking** — Google Maps integration for location-based services (for Carpo flow).
- 💳 **Payments** — Integrated Paystack payment flow (card, transfer, etc).
- 📦 **Modular Architecture** — Bloc pattern with separation of concerns.
- 🎨 **UI/UX Matching** — Fully matches provided design prototypes with clean reusable widgets.
- 🔁 **Pull-to-Refresh & Pagination** — Optimized for performance.

---

## 🧱 Architecture

- **State Management**: `flutter_bloc`
- **Networking**: `dio`
- **UI**: Custom reusable widgets
- **Routing**: Navigator 2.0-ready setup
- **Third-Party**: Google Maps, Paystack, Fluttertoast, SpinKit

---


## 🔍 Search Feature

**Filter Types Supported:**
- `USERS`
- `POSTS`
- `JOBS`
- `BUSINESSES`

Authorization: Bearer <token>
Accept: application/json



💳 Payment Flow (Paystack)
Users can initiate and complete payments directly from the app.

Backend handles transaction verification.

Supported methods: card, transfer, cash

🗺 Google Maps Integration
In the Carpo Module (for ride sharing):

Users can select pickup/destination

Track rides in real-time

Save frequent routes

See live markers and polyline directions

🧪 Dev Notes
Ensure .env or secure storage is used to manage API keys (e.g., Google Maps, Paystack)

Use flutter_dotenv or secure token storage for production

Token expiration is handled with refresh token logic (extend as needed)

| Package                | Purpose                         |
| ---------------------- | ------------------------------- |
| `dio`                  | HTTP client for API calls       |
| `flutter_bloc`         | State management (Bloc pattern) |
| `equatable`            | Value comparison for states     |
| `google_maps_flutter`  | Maps & directions               |
| `fluttertoast`         | Toast notifications             |
| `flutter_spinkit`      | Loaders                         |
| `cached_network_image` | Efficient image loading         |
| `provider`             | Global state access             |


👥 Contributors
Frontend: [@emmakade](https://github.com/emmakade) &  [@AFROSCHOLAR-PEA](https://github.com/AFROSCHOLAR-PEA) (Flutter Developer)

Backend: Python Developer (2geda API team)
