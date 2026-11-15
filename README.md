# 🚀 Mostafa Mohamed Elsayed — Computer & Software Engineer Portfolio

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Next.js](https://img.shields.io/badge/Next.js-000000?style=for-the-badge&logo=nextdotjs&logoColor=white)](https://nextjs.org)
[![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)](https://typescriptlang.org)
[![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com)
[![Vercel](https://img.shields.io/badge/Vercel-000000?style=for-the-badge&logo=vercel&logoColor=white)](https://vercel.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

A responsive, high-performance web portfolio built with **Flutter Web**. Designed with a dark-mode palette (`#0D1117`), featuring serverless contact form integration via **EmailJS**, interactive technology chips with dynamic skill-bar highlighting, categorized project cards with animated filtering (All / Mobile / Web), and mobile/desktop cross-platform responsiveness.

---

## 🌟 Live Demo & Preview

> 🔗 **Live Website**: Deployable on Vercel with automated CI/CD!

---

## ✨ Key Features

### 1. 🎯 Hero Section
* **Professional Positioning**: "Computer & Software Engineer" title with dynamic typewriter subtitle cycling "Flutter & Full-Stack Developer".
* **Canvas-Painted Particle System**: Lightweight floating particles with code symbols (`<>`, `{}`, `Dart`, `void`, `=>`), adaptively scaled down on mobile for 60fps performance.
* **Direct CV Download**: Instant access to PDF resume with external application launch.

### 2. 👨‍💻 About Me & Interactive Skills Matrix
* **Professional Bio**: Software Engineer and Computer Engineering graduate building cross-platform mobile apps with Flutter and full-stack web platforms with Next.js, TypeScript, and Supabase.
* **Education & Certification**: B.Sc. Computer Engineering (2026), Bihira Higher Institute of Engineering and Technology (Graduation Project: A+). Certification: The Complete Flutter Development Bootcamp with Dart (Udemy).
* **Grouped Technical Skills & Chips**:
  * **Languages**: Dart, TypeScript, JavaScript, Python
  * **Mobile**: Flutter, Cross-Platform iOS & Android, Provider, Dio, Clean Architecture
  * **Web**: Next.js, React, Tailwind CSS, shadcn/ui, Framer Motion, Zod, React Hook Form, i18n (AR/EN)
  * **Backend & Databases**: Supabase, PostgreSQL, Row-Level Security, Firebase, REST APIs, .NET REST API, JWT, Docker
  * **Hardware & IoT**: BLE, Google Nearby Connections API, Wi-Fi Direct, TCP Sockets, Arduino, TinyML
  * **Tools & AI**: Git, GitHub, Vercel, Google Gemini API, Claude Code, Windsurf, Antigravity, Android Studio Gemini
* **Interactive Highlighting**: Tap any tech chip to dynamically highlight its corresponding skill bar with glowing ambient illumination.

### 3. 💼 Featured Projects
Includes animated project filtering (**All / Mobile / Web**) with instant response and no layout jump:
* **[Weave](https://github.com/MostafaMo426/Weave)** (Mobile) — Off-Grid P2P Chat App | Flutter, Dart, Google Nearby Connections API | Nov 2025 – Dec 2025. BLE discovery upgraded to Wi-Fi Direct (SoftAP) up to 80m.
* **[Lanco](https://github.com/MostafaMo426/Lanco)** (Mobile) — LAN Offline Chat Application | Flutter, Dart, TCP Sockets | Dec 2025 – Jan 2026. 100% offline Host/Client TCP sockets with bilingual EN/AR (RTL) messaging.
* **[EdgeVoice](https://github.com/MostafaMo426/EdgeVoice)** (Mobile) — AI Smart Home App | Flutter, Dart, BLE, .NET REST API, Provider | Feb 2026 – May 2026. Graduation Project (Grade: A+).
* **[PetroProf](https://petroprof.vercel.app)** (Web) — B2B Rope Access Training & Manpower Platform | Next.js, TypeScript, Supabase | 2026. B2B SaaS portal with Gemini AI integration and Vercel deployment.
* **[RopeLink](https://ropelink.vercel.app)** (Web) — Industrial Manpower Marketplace | Next.js 16, React 19, Supabase, PostgreSQL | 2026. Bilingual (AR/EN) marketplace with weighted matching and 62 automated tests.
* **Action Buttons**: Mobile cards link to GitHub; Web cards link to Live Demo; integrated "View All Projects on GitHub" link below.

### 4. 🌐 Connect & Socials
* Direct cards for **GitHub**, **LinkedIn**, and **WhatsApp** (`wa.me`) using `LaunchMode.externalApplication`.

### 5. 📬 Serverless EmailJS Contact Form
* **EmailJS Integration**: Direct email dispatch without requiring a backend server.
* **Comprehensive Validation**: Name, Email (Regex), Subject, and Message (min 10 characters) with inline error text.
* **Interactive States**: Default, Loading (`CircularProgressIndicator`), Success (`Message Sent! 🎉` with auto-reset timer), and Error handling.

### 6. 📱 Responsive & Cross-Platform
* Breakpoints: **Mobile (0–600px)**, **Tablet (601–1024px)**, and **Desktop (1025px+)**.
* Responsive hamburger navigation drawer with frosted glass styling and touch-friendly targets (≥48px).

---

## 🛠️ Tech Stack

* **Framework**: Flutter Web (Stable Channel)
* **Language**: Dart
* **Styling & Theme**: Custom AppTheme with Flutter Blue (`#54C5F8` / `#0175C2`), Dart Teal (`#00B4AB`), and Deep Background (`#0D1117`)
* **Animations**: `flutter_animate`
* **Typography**: Google Fonts (Inter)
* **Email Service**: EmailJS Browser SDK with Dart JS interop
* **Deployment Platform**: Vercel

---

## 📂 Project Structure

```text
my_portfolio/
├── assets/
│   └── Me.jpeg                  # Profile photo asset
├── lib/
│   ├── main.dart                # Application entry point & main single-page scroll
│   ├── sections/
│   │   ├── hero_section.dart    # Hero header & infinite typewriter
│   │   ├── about_section.dart   # Bio, interactive chips & animated skill bars
│   │   ├── projects_section.dart# Responsive project cards grid
│   │   ├── connect_section.dart # Social media & contact links
│   │   ├── contact_section.dart # EmailJS form with state handling
│   │   └── footer_section.dart  # Footer credits
│   ├── theme/
│   │   └── app_theme.dart       # Design system, color tokens & gradients
│   └── widgets/
│       ├── nav_bar.dart         # Sticky header with responsive mobile menu
│       ├── particle_background.dart # Canvas code particles
│       ├── scroll_aware_widget.dart # Scroll visibility observer
│       └── section_wrapper.dart # Responsive layout container
├── web/
│   ├── index.html               # Web bootstrap, SEO meta tags & EmailJS SDK
│   └── manifest.json            # PWA configuration
├── build.sh                     # Automated Linux build script for Vercel CI/CD
├── vercel.json                  # Vercel deployment configuration & SPA routing
├── package.json                 # Vercel auto-detection build command
└── pubspec.yaml                 # Flutter dependencies & assets declaration
```

---

## 🚀 Deploying on Vercel

This repository is pre-configured with `vercel.json`, `build.sh`, and `package.json` for automatic zero-configuration Vercel deployment.

### Method 1 — Deploy via Vercel Dashboard (Recommended)

1. Push this repository to your **GitHub** account (`https://github.com/MostafaMo426/my_portfolio`).
2. Go to **[vercel.com](https://vercel.com)** and sign in with GitHub.
3. Click **"Add New..."** ➔ **"Project"** and select `my_portfolio`.
4. Vercel will automatically detect the settings:
   * **Framework Preset**: `Other`
   * **Build Command**: `bash build.sh` (or `npm run build`)
   * **Output Directory**: `build/web`
5. Click **"Deploy"**. Vercel will clone Flutter, compile the release bundle, and deploy your site to a global CDN with free SSL!

---

### Method 2 — Deploy via Vercel CLI

If you have Node.js installed on your machine:

1. Install the Vercel CLI:
   ```bash
   npm install -g vercel
   ```

2. Build the Flutter Web release bundle locally:
   ```bash
   flutter build web --release
   ```

3. Deploy to production:
   ```bash
   vercel --prod
   ```

---

## 💻 Local Development

### Prerequisites
* Flutter SDK (3.22+ or 3.27+)
* Google Chrome, Brave, or Edge

### Running the App
1. Clone the repository:
   ```bash
   git clone https://github.com/MostafaMo426/my_portfolio.git
   cd my_portfolio
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run locally:
   ```bash
   flutter run -d chrome --web-port 8080
   ```
   *Or for Brave Browser:*
   ```bash
   flutter run -d web-server --web-port 8080
   ```

### Terminal Commands during execution:
* Press **`r`** for **Hot Reload**.
* Press **`R`** (Shift + R) for **Hot Restart**.
* Press **`q`** to quit.

---

## 📬 Contact & Connect

* **Email**: [safymo81@gmail.com](mailto:safymo81@gmail.com)
* **LinkedIn**: [mostafa-mohamed-00435b332](https://www.linkedin.com/in/mostafa-mohamed-00435b332/)
* **WhatsApp**: [+20 120 485 2902](https://wa.me/201204852902)
* **GitHub**: [@MostafaMo426](https://github.com/MostafaMo426)

---

Developed with 💙 by **Mostafa Mohamed Elsayed**
