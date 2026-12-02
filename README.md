# 🚀 FastAPI Full-Stack Blog & REST API

A full-stack blog web application and REST API built from scratch with **Python** and **FastAPI**, created as a hands-on learning repository following Corey Schafer's [Python FastAPI Tutorial: Full Course for Beginners](http://www.youtube.com/watch?v=iukOehU5aF4).

![Python](https://img.shields.io/badge/Python-3.11+-3776AB?logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-Framework-009688?logo=fastapi&logoColor=white)
![Pydantic](https://img.shields.io/badge/Pydantic-Validation-E92063)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-ORM-D71F00)
![Jinja2](https://img.shields.io/badge/Jinja2-Templates-B41717)

---

## 🧭 Table of Contents
- [Overview & Vision](#-overview--vision)
- [What I'm Building](#-what-im-building)
- [Course & Feature Roadmap](#-course--feature-roadmap)
- [Planned Tech Stack](#-planned-tech-stack)
- [Expected Project Structure](#-expected-project-structure)
- [Getting Started](#-getting-started)
  - [Prerequisites](#1-prerequisites)
  - [Clone & Run Locally](#2-clone--run-locally)
  - [Interactive API Docs](#3-interactive-api-docs)
- [Reference & Credits](#-reference--credits)

---

## 💡 Overview & Vision

Rather than building isolated toy scripts, this repository tracks a complete end-to-end web application built from the ground up—combining **JSON REST API endpoints** for programmatic access with **server-rendered HTML pages** for browser users.

This is my **first commit** setting up the foundation, project vision, and workflow so every subsequent commit can reflect real progress across models, authentication, background tasks, testing, and deployment.

---

## 🎯 What I'm Building

By the end of this build, the application is designed to support:

- **Dual-Mode Web Experience:** RESTful JSON endpoints alongside Jinja2 HTML pages (including light/dark mode support and JavaScript-powered API calls).
- **Content & Feed Management:** Creating, viewing, editing, and deleting blog posts with ownership/authorization checks and dynamic pagination ("load more" posts).
- **User Accounts & Security:** Registration, login, password hashing, JWT authentication, protected routes, profile updates, and password reset emails via background tasks.
- **File & Media Handling:** Uploading user profile images and evolving storage from local handling to cloud object storage.
- **Production Readiness:** Database migrations, automated tests, containerization, and cloud deployment.

---

## 🗺️ Course & Feature Roadmap

| Stage | Focus Area | Status |
| :--- | :--- | :---: |
| **01** | Project setup, basic JSON & HTML routes, automatic API docs 
| **02** | Jinja2 templates, layout inheritance, light/dark mode & frontend JS
| **03** | Path parameters, error handling & Pydantic request/response schemas
| **04** | SQLAlchemy models, relationships, CRUD (`PUT`/`PATCH`/`DELETE`) & pagination
| **05** | Sync vs. async routes & router-based project organization
| **06** | User registration, login, password hashing, JWT auth & protected routes
| **07** | Profile updates, file uploads, background email tasks & Alembic migrations
| **08** | PostgreSQL, cloud storage (AWS S3 / Boto3), Pytest & deployment (VPS / Docker)

---

## 🧰 Planned Tech Stack

### Core Application
- **Language:** Python
- **Web Framework:** FastAPI (with Uvicorn / FastAPI CLI)
- **Data Validation:** Pydantic

### Persistence & Migrations
- **ORM:** SQLAlchemy
- **Migrations:** Alembic
- **Databases:** SQLite (development) $\rightarrow$ PostgreSQL (production)

### Frontend, Auth & Tooling
- **Templates & UI:** Jinja2, HTML, CSS, JavaScript
- **Auth & Security:** Password hashing & JWT tokens
- **Package & Environment Management:** `uv` (or `pip` + `venv`)
- **Testing & Deployment:** Pytest, Docker, cloud/server deployment

---

## 📁 Expected Project Structure

As modules are added across lessons, the repository will grow into a structured layout similar to:

```text
fastapi-blog/
├── app/
│   ├── routers/            # Modular API & web route handlers
│   ├── models.py           # SQLAlchemy database models
│   ├── schemas.py          # Pydantic validation schemas
│   ├── database.py         # Database engine & session setup
│   ├── auth.py             # Hashing, JWT & current-user dependencies
│   └── main.py             # FastAPI app initialization & middleware
├── templates/              # Jinja2 HTML templates (layout, home, errors, etc.)
├── static/                 # CSS, JS & uploaded assets
├── tests/                  # Pytest test suite
├── pyproject.toml          # Project metadata & dependencies
└── README.md               # Repository overview & setup guide

---

## 🚀 How to Use This Repository

### 1. Clone the Repository
```bash
git clone [https://github.com/](https://github.com/)<SmitgohelDarshan>/<FastAPI_Blog_Project>.git
cd <FastAPI_Blog_Project>