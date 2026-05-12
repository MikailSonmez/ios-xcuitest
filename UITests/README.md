# 🍏 iOS BDD Automation Framework (XCUITest + Swift)

A scalable **iOS UI test automation framework** built using **XCTest**, **Page Object Model (POM)**, and **BDD (Gherkin-style structure)**.

This framework is designed for **real-world QA automation scenarios** including Login and Checkout flows.

---

## 🚀 Tech Stack

- Swift
- XCTest (Apple native UI testing)
- XCUITest
- BDD (Gherkin style structure)
- Page Object Model (POM)
- Custom Hooks (Before/After)
- Screenshot on failure support
- Logging system

---

## 📁 Project Structure

```text
MyBDDFramework
│
├── UITests
│   ├── BDD
│   │   ├── Features
│   │   │   ├── Login.feature
│   │   │   ├── Checkout.feature
│   │   │
│   │   ├── StepDefinitions
│   │   │   ├── LoginSteps.swift
│   │   │   ├── CommonSteps.swift
│   │   │
│   │   ├── Pages
│   │   │   ├── BasePage.swift
│   │   │   ├── LoginPage.swift
│   │   │   ├── HomePage.swift
│   │   │
│   │   ├── Hooks
│   │   │   ├── BeforeAfterHooks.swift
│   │   │
│   │   ├── Utils
│   │   │   ├── TestData.swift
│   │   │   ├── Logger.swift
│   │   │   ├── ScreenshotUtil.swift
│   │   │
│   │   ├── Runner
│   │   │   ├── BDDRunner.swift
│   │
│   └── MyUITests.swift