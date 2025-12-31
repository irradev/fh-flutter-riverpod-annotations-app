## 🧠 Riverpod with Annotations — Practical Exercise

This repository contains a Flutter practice project that explores state management using **Riverpod Annotations**. It is based on the course *“Riverpod con Anotaciones”* from DevTalles, and it applies the same app logic as a previous Riverpod project — but using **code generation and annotations** to simplify provider setup and state logic.

🧾 **Course reference and credit:**
👉 [Mini-Curso: Riverpod providers con anotaciones](https://fernando-herrera.com/course/riverpod/)

---

## 📌 Purpose of this project

This is a hands-on exercise to:

* Understand how Riverpod Annotations generate providers automatically.
* Compare traditional provider declarations vs. annotation-driven providers.
* Simplify state management without writing boilerplate.
* Focus on clean, maintainable architecture in Flutter apps.

Most provider types from the classic Riverpod example are included here, with the **exception** of:

* `StateNotifierProvider`
* `ChangeNotifierProvider`

These are omitted because with annotations, much of that complexity is automatically handled.

---

## 📦 What you learn

This project illustrates how to:

* Use `@riverpod` annotations to define providers.
* Generate provider boilerplate with the `build_runner`.
* Use `FutureProvider` and `StreamProvider` style via annotations.
* Consume providers in Flutter widgets with generated code.
* Structure Flutter app state in a more concise and maintainable way.

---

## 🚀 Getting Started

### 1. Clone the repos

```bash
git clone https://github.com/irradev/fh-flutter-riverpod-annotations-app.git
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Generate code using build_runner

```bash
flutter pub run build_runner build --d
```

This step is required because Riverpod Annotations relies on code generation.

### 4. Run the application

```bash
flutter run
```

---

## 🧩 Providers Illustrated

Using Riverpod Annotations, you’ll see:

* **Annotation-driven providers** (`@riverpod`) that generate code
* Providers that expose:

  * Values
  * Async data
  * Logic handled by generated state notifiers
* Comparison to classic provider logic

This removes boilerplate and supports more scalable code as your app grows.

---

## 🧠 Why This Matters

Using Riverpod Annotations provides:

* **Less boilerplate**
* **Cleaner provider declarations**
* **Easier refactor paths**
* **Better readability**
* Provider logic that is **testable and maintainable**

This exercise gives a real sense of how Flutter apps can scale state management cleanly.

---

## ✍️ Notes & Next Steps

This project omits some provider types (like `StateNotifierProvider`) because Riverpod Annotations handles many use cases automatically. You can extend this exercise by:

* Adding more complex state logic via generated notifiers
* Integrating API calls with annotation-based providers
* Writing tests for the generated providers
* Comparing performance and readability against traditional Riverpod usage

---

## 📬 Contact

If you have questions or feedback about this project:

📧 **Email:** [israeldevcorel@gmail.com](mailto:israeldevcorel@gmail.com)
💼 **LinkedIn:** [https://www.linkedin.com/in/irradev](https://www.linkedin.com/in/irradev)

---

## 📜 Credits

Big thanks to **[DevTalles](https://cursos.devtalles.com)
** and the instructor **Fernando Herrera** for guiding the concepts applied in this project.
