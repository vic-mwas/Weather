# 🌤️ Flutter Weather App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/REST%20API-FF6B35?style=for-the-badge&logo=icloud&logoColor=white" alt="REST API" />
  <img src="https://img.shields.io/badge/Weather-4FC3F7?style=for-the-badge&logo=cloudflare&logoColor=white" alt="Weather" />
</p>

<p align="center">
  <strong>A simple Flutter weather application that fetches live weather data from an API.</strong>
</p>

<p align="center">
  🌤️ Live Weather &nbsp;•&nbsp; 📡 REST API &nbsp;•&nbsp; 📱 Flutter &nbsp;•&nbsp; 🌍 Real-Time Data
</p>

---

# 🌤️ About the Project

This is a simple **Flutter Weather App** created to learn how a Flutter application can communicate with an external API and display live information to the user.

The application sends a request to a weather API, receives the response, processes the returned data, and displays the current weather information in a simple and user-friendly interface.

The main goal of this project is not to build a complex weather platform, but to understand the fundamentals of:

- 🌐 API communication
- 📡 HTTP requests
- 📦 JSON data
- 🎯 Dart models
- 🔄 Asynchronous programming
- 🎨 Displaying API data in Flutter

---

# ✨ Features

- 🌤️ Fetch live weather information
- 🌍 Search weather by location/city
- 🌡️ Display current temperature
- ☁️ Display weather conditions
- 💨 Display weather information returned by the API
- 🔄 Refresh weather data
- ⚡ Simple and lightweight UI
- 📱 Flutter mobile interface

---

# 🔄 How It Works

The application follows a simple flow:

```text
        👤 User
          │
          │ Select/Search Location
          ▼
   ┌─────────────────┐
   │  Flutter App    │
   └────────┬────────┘
            │
            │ HTTP Request
            ▼
   ┌─────────────────┐
   │   Weather API   │
   └────────┬────────┘
            │
            │ JSON Response
            ▼
   ┌─────────────────┐
   │  Dart / Flutter │
   │  Parse Response │
   └────────┬────────┘
            │
            ▼
   ┌─────────────────┐
   │   Weather UI    │
   │                 │
   │   🌤️ 24°C       │
   │   Thika         │
   │   Partly Cloudy │
   └─────────────────┘
