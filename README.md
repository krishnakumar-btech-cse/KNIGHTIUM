<div align="center">

# 🛡️ KNIGHTIUM
### AI-Powered Intelligent Emergency Response Platform

> *"The world built emergency numbers. We built emergency intelligence."* <br> **— THE VOID**

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)

**KNIGHTIUM** is a cutting-edge, AI-powered emergency response platform engineered to eliminate critical delays during high-stress scenarios. By intuitively guiding users, pinpointing the nearest responders in real-time, and enabling rapid, decentralized coordination, KNIGHTIUM is built for moments where every second dictates survival.

[Features](#-key-features) •
[Architecture](#-system-architecture) •
[Tech Stack](#-tech-stack) •
[Database](#%EF%B8%8F-database-design) •
[Installation](#-installation)

</div>

---

## 🚨 The Problem

During critical emergencies—be it a severe road collision, an unexpected fire, an acute medical crisis, or a public safety incident—victims and bystanders often lose precious time due to:

- **Panic-Induced Confusion:** Cognitive overload during extreme stress.
- **Responder Ambiguity:** Inability to instantly determine and contact the correct emergency service.
- **Communication Latency:** Slow and fragmented interactions with traditional dispatchers.
- **Accessibility Barriers:** Lack of inclusive support for the differently-abled.
- **Bystander Paralysis:** No structured assistance framework for witnesses.

Traditional systems provide you with a phone number. **KNIGHTIUM provides you with an intelligent coordination engine.**

---

## ✨ Key Features

### 🤖 AI Emergency Intelligence
- **Context-Aware Triage:** Dynamic, AI-driven assessment of the emergency.
- **Real-Time Classification:** Instantly categorizes incidents into Medical, Police, Fire & Rescue, or Unknown Urgent scenarios.
- **Guided Workflows:** Step-by-step assistance when users need it most.

### 📍 Smart Emergency Routing
Automatically identifies and routes to the nearest critical infrastructure based on high-precision real-time geolocation:
- 🚑 **Ambulances**
- 🏥 **Hospitals**
- 🚓 **Police Stations**
- 🚒 **Fire & Rescue Units**

### 🚨 Intelligent SOS Activation
- **Zero-Friction Trigger:** One-tap SOS activation designed for high-adrenaline situations.
- **Accident Prevention:** Built-in 5-second rollback countdown to cancel false alarms.
- **Rapid Escalation:** Instantaneous initialization of emergency workflows.

### 👀 Witness Assistance Mode
Empowers bystanders to act decisively. Invaluable when:
- The victim is unconscious or unresponsive.
- The primary user is unable to communicate.
- Urgent, third-party intervention is mandated.

### ♿ Accessibility-First Design
Engineered for universal inclusivity, ensuring no one is left behind:
- Voice-assisted interactions.
- Oversized, high-contrast touch controls.
- Simplified decision trees minimizing cognitive load.
- Comprehensive support for differently-abled individuals.

### 🔄 Resilient Escalation Engine
A fail-safe mechanism guaranteeing response:
- If primary responders are unavailable, alternate units are instantly dispatched.
- Automated alerts sent to designated emergency contacts.
- Fallback logic ensures the request is never dropped.

---

## 🏗️ System Architecture

KNIGHTIUM operates on a seamless, modular lifecycle designed for maximum reliability:

```mermaid
graph TD;
    A[User Trigger SOS / Witness] --> B[Rollback Countdown];
    B --> C[AI Emergency Assessment];
    C --> D[Precision Location Capture];
    D --> E[Nearest Service Detection];
    E --> F[Emergency Communication];
    F --> G[Response Confirmation];
    G --> H[Escalation / Completion];
```

---

## 🛠️ Tech Stack

Engineered for extreme reliability, low latency, and cross-platform performance.

- **Frontend:** [Flutter](https://flutter.dev/) - Ensuring a buttery-smooth, responsive UI across iOS and Android.
- **Backend as a Service:** [Supabase](https://supabase.com/) - Scalable, secure, and real-time.
- **Database:** PostgreSQL enriched with PostGIS for advanced geospatial queries.
- **Core APIs & Integrations:**
  - High-Accuracy Geolocation APIs
  - Native Phone Dialer & SMS Automation
- **AI Layer:** Custom emergency triage intelligence model.

---

## 🗄️ Database Design

A robust schema built to track, manage, and escalate critical events.

**Core Entities:**
- `users`
- `emergency_contacts`
- `service_providers`
- `incidents`
- `incident_actions`
- `incident_notifications`
- `incident_status_log`

**Capabilities:** Complete emergency lifecycle tracking, rapid service spatial lookups, deterministic response escalation, and immutable event logging.

---

## 📱 UI / UX Modules

A zero-thinking, high-contrast interface. Every screen is designed to reduce friction.

- **Splash Screen** | **Home SOS Screen** | **Countdown Screen**
- **AI Assistant Screen** | **Service Search Screen**
- **Active Emergency Status** | **Confirmation Screen**
- **Escalation Screen** | **Witness Mode Interface**
- **Profile & Emergency Contacts** | **Settings**

---

## 🔥 Innovation Highlights

KNIGHTIUM transcends the concept of a standard SOS app. It is a paradigm shift in personal safety.

- **AI-Guided Triage:** Moving from static forms to conversational, intelligent assessment.
- **Witness-First Paradigm:** Structuring bystander intervention.
- **Accessibility-Driven Panic UX:** Interface designed specifically for human physiological panic responses.
- **Unified Coordination:** Merging responder dispatch with personal emergency contacts.

---

## 🚀 Future Scope

The roadmap to standardizing emergency intelligence:

- **Responder Ecosystem:** Dedicated dashboards and login portals for Hospitals, Police, and Ambulances.
- **Live Tracking:** Real-time geospatial tracking of dispatched responders.
- **Multilingual AI:** Voice interactions in diverse global languages.
- **Civic Integration:** Direct hooks into official state emergency infrastructure.
- **Predictive Intelligence:** Proactive safety warnings based on smart city data.

---

## ⚙️ Installation

### Prerequisites
- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- [Supabase Project](https://supabase.com/)

### Setup

```bash
# Clone the repository
git clone https://github.com/yourusername/knightium.git

# Navigate to the project directory
cd knightium

# Install dependencies
flutter pub get

# Setup your .env file with Supabase credentials
# (Create a .env file based on the provided .env.example)

# Run the app
flutter run
```

---

<div align="center">
<b>KNIGHTIUM</b> • Engineered to Save Lives
</div>
