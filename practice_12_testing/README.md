# Практична робота 12 (Частина 2): Widget тести та Integration тести

**Тема:** Widget тестування UI компонентів та Integration тести

**Варіант 1:** Додаток для нотаток (Notes App)  

---

## Опис реалізованого додатку

Додаток для управління нотатками побудований на Flutter із використанням патерну управління станом **Provider** (`ChangeNotifierProvider` + `NotesProvider`):

* **Створення та редагування нотаток (`NoteFormWidget`, `NoteFormScreen`):**
  * обов'язкове поле `Title` із відображенням повідомлення про помилку, якщо поле порожнє;
  * поле `Body` з перевіркою мінімальної довжини (від 10 символів) та динамічним лічильником символів;
  * кнопка `Save` активується лише за умови валідності обох полів.
* **Список нотаток (`NoteListScreen`):**
  * відображення екрану `EmptyState` («No notes yet»), коли список порожній;
  * рендеринг списку нотаток через `ListView.builder` та `ListTile`;
  * кнопка `FloatingActionButton` для переходу до створення нової нотатки.
* **Картка нотатки (`NoteCard`):**
  * виведення заголовка, прев'ю тексту (перші 50 символів) та дати створення;
  * контекстне меню (`Edit`, `Delete`) при довгому натисканні (`onLongPress`);
  * видалення свайпом вправо (`Dismissible`) із діалоговим вікном підтвердження (`AlertDialog`).

---

## Структура проєкту та тестів

```text
practice_12_testing/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── note.dart
│   ├── providers/
│   │   └── notes_provider.dart
│   ├── screens/
│   │   ├── note_form_screen.dart
│   │   └── note_list_screen.dart
│   └── widgets/
│       ├── note_card.dart
│       └── note_form_widget.dart
├── test/
│   └── widgets/
│       ├── screens/
│       │   └── note_list_screen_test.dart
│       └── widgets/
│           ├── note_card_test.dart
│           └── note_form_widget_test.dart
├── integration_test/
│   └── app_test.dart
└── pubspec.yaml
```

---

## Покриття тестами

### 1. Widget тести (12 тест-кейсів)
У тестах використано `find.byKey`, `find.text`, `find.byType`, `find.byIcon`, а також матчери `findsOneWidget`, `findsNothing`, `findsNWidgets`:

* **`test/widget/widgets/note_form_widget_test.dart` (4 тести):**
  1. Перевірка обов'язковості поля `Title` та відображення/зникнення помилки валідації.
  2. Перевірка мінімальної довжини поля `Body` (10 символів).
  3. Перевірка стану кнопки `Save` (неактивна при невалідних даних, активна та викликає callback при валідних).
  4. Перевірка роботи лічильника символів для поля `Body`.
* **`test/widget/widgets/note_card_test.dart` (4 тести):**
  5. Перевірка відображення заголовка, обрізаного прев'ю (50 символів) та форматованої дати.
  6. Перевірка відкриття меню дій (`Edit`, `Delete`) при довгому натисканні (`longPress`).
  7. Перевірка свайпу вправо з появою діалогу підтвердження та скасуванням видалення (`Cancel`).
  8. Перевірка свайпу вправо з підтвердженням видалення (`Confirm`) та викликом `onDelete`.
* **`test/widget/screens/note_list_screen_test.dart` (4 тести):**
  9. Відображення `EmptyState` при порожньому стані `NotesProvider`.
  10. Відображення списку `ListTile` із заголовками та прев'ю за наявності нотаток у `NotesProvider`.
  11. Перевірка наявності `FloatingActionButton` на екрані.
  12. Перевірка навігації на екран створення нотатки (`NoteFormScreen`) при натисканні на `FAB`.

### 2. Integration тест (`integration_test/app_test.dart`)
Повний наскрізний сценарій (`user flow`):
1. Запуск додатку та перевірка початкового порожнього екрану (`No notes yet`).
2. Перехід на форму створення, заповнення полів `Title` і `Body` та збереження нотатки.
3. Відкриття меню через довгий тап, редагування нотатки та перевірка оновлених даних у списку.
4. Видалення нотатки свайпом вправо з підтвердженням у діалозі та перевірка повернення до порожнього списку.

---

## Інструкції для запуску тестів

### 1. Встановлення залежностей
Перейдіть у папку проєкту та завантажте пакети:
```bash
cd practice_12_testing
flutter pub get
```

### 2. Запуск Widget тестів (зі збором coverage)
```bash
flutter test --coverage
```

### 3. Запуск Integration тесту
Перед запуском переконайтеся, що запущено Android-емулятор / iOS-симулятор або підключено фізичний пристрій (`flutter devices`):
```bash
flutter test integration_test/app_test.dart
```

---

## Декларація використання ШІ

* **Назва інструменту ШІ:** Google Gemini.
* **Мета використання:** Допомога у виборі оптимального варіанту завдання, проєктуванні архітектури додатку для нотаток на основі `Provider`, написанні UI-компонентів і структуризації widget- та integration-тестів відповідно до вимог методичних вказівок.
* **Текстовий запит (промпт):** Запит на допомогу з реалізацією додатку для нотаток, widget- та integration-тестування у Flutter відповідно до вимог обраного варіанту, структури каталогів та критеріїв оцінювання.
* **Фрагменти згенерованого контенту:** Шаблонна структура файлів проєкту (`lib/models/note.dart`, `lib/providers/notes_provider.dart`, `lib/widgets/note_form_widget.dart`, `lib/widgets/note_card.dart`, `lib/screens/note_list_screen.dart`, `lib/screens/note_form_screen.dart`), базові тест-кейси у `test/widget/` та сценарій наскрізного тестування в `integration_test/app_test.dart`.
* **Опис власного доопрацювання:** Самостійно ініціалізовано Flutter-проєкт у власному репозиторії, скориговано обмеження версії Dart SDK у `pubspec.yaml` (`>=3.10.0 <4.0.0`) для усунення помилок аналізатора, перевірено код через `flutter analyze`, локально запущено всі 12 widget-тестів (`flutter test --coverage`) та виконано integration-тест на Android-емуляторі (`flutter test integration_test/app_test.dart`), організовано поетапну історію комітів у Git.