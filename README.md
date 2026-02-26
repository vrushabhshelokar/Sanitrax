# README.md

# 🧼 SANITRAX

### Smart Public Toilet Monitoring & Maintenance System

**Track:** Intelligent Asset & Resource Management

> **Sanitrax** is an AI + IoT powered smart sanitation monitoring system designed to improve cleanliness, optimize staff operations, and enable citizens to access hygienic public toilets in real-time.

----

## 📌 Project Modules Overview

| **Module**           | **Tech Stack** | **Description**                                |
| -------------------- | -------------- | ---------------------------------------------- |
| **📱 Staff App**     | Flutter        | Cleaner task management & reporting            |
| **🧑‍💼 Admin App**  | Flutter        | Dashboard for monitoring & assignment          |
| **🌐 User Web**      | React + Vite   | Citizen portal for finding toilets & reporting |
| **👁️ Vision AI**    | YOLO v8        | Automated cleanliness detection                |
| **🧠 Predict AI**    | Python         | Cleaning time prediction engine                |
| **🔁 Assign Engine** | Python         | Staff routing & task allocation                |
| **☁️ Backend**       | Appwrite       | Auth, Database, & Real-time logic              |
| **🔌 IoT Sensors**   | ESP32          | Hardware for usage & supply tracking           |

----

## ✅ MASTER TODO LIST

### 📱 Sanitrax Staff App (Flutter Cleaner App)

- [ ] Setup Flutter project structure
- [ ] Implement authentication (Appwrite login)
- [ ] Fetch assigned tasks from backend
- [ ] Task list UI (pending / completed)
- [ ] Task detail screen
- [ ] Mark task as completed
- [ ] Upload cleaning proof (photo)
- [ ] Auto timestamp logging
- [ ] Geo-tagging of task completion
- [ ] Push notifications for new tasks
- [ ] Offline mode support (sync later)
- [ ] Dark mode UI

### 🧑‍💼 Sanitrax Admin App (Flutter Dashboard)

- [ ] Admin login (Appwrite auth)
- [ ] Dashboard overview (toilets, complaints, staff)
- [ ] Real-time toilet status panel
- [ ] View sensor data (water, usage, cleanliness)
- [ ] View complaints from users
- [ ] Approve/assign cleaning tasks
- [ ] Manual task creation
- [ ] Staff performance tracking
- [ ] Maintenance logs
- [ ] Analytics graphs (usage vs cleaning)
- [ ] Export report (PDF/CSV)

### 🌐 Sanitrax User Website (React + Vite)

- [ ] Project setup (React + Vite)
- [ ] Map view of nearby toilets
- [ ] Live cleanliness score display
- [ ] Crowd/usage indicator
- [ ] Toilet detail page
- [ ] Report issue form
- [ ] Upload photo evidence
- [ ] Citizen rating system
- [ ] Multi-language support (English/Hindi/Marathi)
- [ ] PWA support (installable web app)

### 👁️ Sanitrax Vision AI (Cleanliness Detection)

- [ ] Collect dataset (clean vs dirty toilets)
- [ ] Data labeling (floor, garbage, stains)
- [ ] Model selection (MobileNet / YOLO / TFLite)
- [ ] Train classification model
- [ ] Cleanliness scoring logic (0–100)
- [ ] Optimize for edge deployment
- [ ] Integrate with backend API
- [ ] Test on real images
- [ ] Accuracy evaluation & tuning

### 🧠 Sanitrax Predict AI (Cleaning Time Prediction)

- [ ] Define input parameters (usage, time, location)
- [ ] Prepare synthetic + real dataset
- [ ] Feature engineering
- [ ] Train regression model
- [ ] Predict next cleaning time
- [ ] Threshold logic for alert generation
- [ ] API endpoint for predictions
- [ ] Dashboard integration
- [ ] Model evaluation (MAE, RMSE)

### 🔁 Sanitrax Assign Engine (Staff Allocation System)

- [ ] Define ward-wise staff mapping
- [ ] Create assignment algorithm
- [ ] Priority-based task allocation
- [ ] Route optimization logic
- [ ] Auto-assign tasks to nearest staff
- [ ] Reassignment logic if task delayed
- [ ] Integration with staff app
- [ ] Admin override option

### ☁️ Appwrite Backend (Database + Auth)

- [ ] Setup Appwrite project
- [ ] **Create Collections:**
  - [ ] Toilets
  - [ ] Users
  - [ ] Staff
  - [ ] Tasks
  - [ ] Complaints
  - [ ] SensorLogs
  - [ ] CleaningLogs
- [ ] Configure authentication (admin/staff/user)
- [ ] API endpoints for all modules
- [ ] Role-based access control
- [ ] Realtime subscriptions
- [ ] File storage (images)
- [ ] Notification triggers

### 🔌 IoT Sensors (ESP32 + Hardware)

- [ ] ESP32 board setup
- [ ] PIR sensor for usage detection
- [ ] Ultrasonic sensor for water level
- [ ] Gas sensor (odor detection optional)
- [ ] Floor wetness sensor
- [ ] Flush usage counter
- [ ] Data transmission to backend (HTTP/MQTT)
- [ ] Power optimization
- [ ] Enclosure design
- [ ] Field testing

----

## 📊 Expected Outcomes

- 📉 **Reduced toilet downtime** via proactive maintenance.
- 🚰 **Optimized water usage** based on sensor analytics.
- 🧹 **Faster cleaning response time** through automated routing.
- 📍 **Real-time toilet discovery** for citizens to improve hygiene access.
- 📈 **Data-driven municipal decisions** based on usage patterns.

## 🚀 Future Enhancements

- **AI-based anomaly detection** (e.g., detecting pipe leaks).
- **Voice-based complaint system** for accessibility.
- **Facial recognition misuse detection** (optional/compliance-based).
- **Smart chemical refill alerts**.
- **Integration with Smart City dashboards**.

----

### 👨‍💻 Team Sanitrax

*Built with ❤️ for Smart Cities & Clean India Mission 🇮🇳*

