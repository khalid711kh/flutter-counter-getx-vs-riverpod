<div align="center">

  # ⏱️ Flutter State Management & Lifecycle Lab
  ### مقارنة شاملة وعملية بين GetX و Riverpod 2.x في فلاتر

  [![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![GetX](https://img.shields.io/badge/GetX-4.6.6-8E44AD?style=for-the-badge&logo=flutter&logoColor=white)](https://pub.dev/packages/get)
  [![Riverpod](https://img.shields.io/badge/Riverpod-2.x-00599C?style=for-the-badge&logo=flutter&logoColor=white)](https://riverpod.dev)
  [![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Live%20Demo-2ea44f?style=for-the-badge&logo=github&logoColor=white)](https://khalid711kh.github.io/flutter-counter-getx-vs-riverpod/)
  [![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)

  <br />

  [🌐 المعاينة المباشرة (Live Demo)](https://khalid711kh.github.io/flutter-counter-getx-vs-riverpod/) •
  [📦 تطبيق GetX](getx_counter) •
  [📦 تطبيق Riverpod](riverpod_counter) •
  [🔬 المعاينة السريعة](preview/preview.html)

</div>

---

## 📋 فهرس المحتويات

- [📌 نبذة عن المشروع](#-نبذة-عن-المشروع)
- [✨ المميزات الرئيسية](#-المميزات-الرئيسية)
- [⚖️ مقارنة معمارية: GetX مقابل Riverpod 2.x](#️-مقارنة-معمارية-getx-مقابل-riverpod-2x)
- [📁 هيكل المشروع](#-هيكل-المشروع)
- [🚀 التشغيل الإعداد المحلي](#-التشغيل-الإعداد-المحلي)
- [🧪 الاختبارات والجودة](#-الاختبارات-والجودة)
- [🌐 النشر والتكامل المستمر (CI/CD)](#-النشر-والتكامل-المستمر-cicd)
- [👤 إعداد وتطوير](#-إعداد-وتطوير)

---

## 📌 نبذة عن المشروع

نفس تطبيق **العداد التفاعلي والمستجيب لدورة الحياة (Interactive Lifecycle-Aware Counter)** مُنفَّذ **مرتين كاملتين** بأسلوبين مختلفين ومنهجيتين حديثتين لإدارة الحالة في فلاتر:

1. **`getx_counter/`**: يعتمد على `GetxController` + `Obx` ومحدد مواقع الخدمات التفاعلي الخفيف.
2. **`riverpod_counter/`**: يعتمد على `Notifier` + `ConsumerWidget` + `autoDispose` مع النمط غير القابل للتعديل (Immutable State).

> [!NOTE]
> **التطابق التام للواجهة والسلوك:**
> النسختان مطابقتان بنسبة 100% في التخطيط البصري، الألوان، الخطوط، الشاشات، والأداء. ملفات الـ Widgets و Models والـ Themes وحقول الواجهات **مطابقة حرفياً** في المجلدين، مما يجعل هذا المشروع مختبراً مثالياً للمقارنة البرمجية الصافية دون أي تأثر بتصميم الواجهة.

---

## ✨ المميزات الرئيسية

### 📱 الشاشات والمكونات
* **شاشة مختبر دورة الحياة (Home Page):**
  * عرض خطوات التجربة العملية وإرشادات الاختبار.
  * زر للانتقال إلى شاشة العداد والتنقل بين المسارات.
  * **سجل الأحداث المباشر (Real-time Lifecycle Logger):** يوضح لحظة إنشاء وإتلاف وإعادة تعيين العناصر.
  * قسم تحليل النتائج والفروق الجوهرية.
* **شاشة العداد (Counter Page):**
  * التحكم في العدّاد (زيادة / إنقاص / تصفير) مع تحديد خطوة العد (`1` / `5` / `10`).
  * **مؤقت تلقائي قابل للإيقاف والضبط:** يزيد العداد كل ثانية مع تحكم كامل (تشغيل / إيقاف مؤقت / إعادة ضبط).
  * **زر "إتلاف وإعادة إنشاء":** محاكاة تفريغ وإعادة بناء الحالة يدوياً لاختبار دورة الحياة.
  * عرض حالة التطبيق الحالية من النظام (`Resumed` / `Paused` / `Inactive` / `Hidden` / `Detached`).

### 🔬 تتبع دورة الحياة الحقيقية
* عند الانتقال لشاشة العداد، يتم إنشاء المتحكم/المزود تلقائياً وترتيب الأحداث.
* عند المغادرة أو الرجوع للشاشة الرئيسية، يتم **إتلاف الكائن فعلياً من الذاكرة** (`Get.delete` في GetX أو `autoDispose` / `onDispose` في Riverpod).
* **إدارة موارد النظام:** يتم إيقاف المؤقت وإلغاء مراقب حالة التطبيق تلقائياً عند الإتلاف لتجنب تسريب الذاكرة (Memory Leaks).
* **مراقبة حالة التطبيق:** يتفاعل التطبيق مع دورة حياة النظام في الخلفية؛ فيتوقف المؤقت عند تصغير التطبيق ويستأنف عند العودة تلقائياً.

---

## ⚖️ مقارنة معمارية: GetX مقابل Riverpod 2.x

> [!IMPORTANT]
> ملخص الفروق التقنية والمعمارية بين الإطارين بناءً على تنفيذ هذا المشروع:

| المعيار / المرحلة | 🟣 GetX (`get`) | 🔹 Riverpod 2.x (`flutter_riverpod`) |
|---|---|---|
| **نمط إدارة الحالة** | تفاعلي قابل للتعديل (Mutable Reactive / `RxInt`) | كائن غير قابل للتعديل (Immutable State / `CounterState`) |
| **إنشاء الحالة** | `onInit()` عند استدعاء `Get.put` | `build()` عند أول قراءة للمزود |
| **بعد أول إطار** | `onReady()` لتنفيذ العمليات بعد الرسم | استدعاء `WidgetsBinding.instance.addPostFrameCallback` |
| **التخلي والإتلاف** | `onClose()` عند `Get.delete` أو مغادرة الصفحة | `ref.onDispose(...)` عند إلغاء المستمعين أو `invalidate` |
| **إعادة الإنشاء** | `Get.delete` ثم إعادة `Get.put` | `ref.invalidate(provider)` (يعيد تنفيذ `build`) |
| **الإتلاف التلقائي** | عبر الـ Bindings أو حذف المتحكم عند مغادرة الشاشة | `NotifierProvider.autoDispose` يتلف تلقائياً عند زوال المستمعين |
| **إعادة بناء الواجهة** | `Obx` يتتبع متغيرات `.obs` داخله ضمناً | `ref.watch` / `ref.listen` داخل `ConsumerWidget` صراحة |
| **حقن الاعتمادية** | `Get.find()` (Service Locator) | `ref.read` / `ref.watch` (حقن اعتماديات صريح ومُختبَر) |
| **مراقبة النظام** | `with WidgetsBindingObserver` داخل المتحكم | `with WidgetsBindingObserver` داخل الـ Notifier |

---

## 📁 هيكل المشروع

```text
flutter-counter-getx-vs-riverpod/
├── .github/
│   └── workflows/
│       └── deploy.yml           # بناء ونشر تلقائي على GitHub Pages
├── getx_counter/                # مشروع GetX الكامل
│   ├── lib/
│   │   ├── controllers/         # CounterController + LifecycleLogger
│   │   ├── models/              # LogEntry data class
│   │   ├── routes/              # AppRoutes
│   │   ├── theme/               # AppTheme & Design System
│   │   ├── views/               # HomePage & CounterPage
│   │   └── widgets/             # Reusable Glassmorphism Components
│   ├── test/                    # Unit & Widget Tests لـ GetX
│   └── pubspec.yaml
├── riverpod_counter/            # مشروع Riverpod 2.x الكامل
│   ├── lib/
│   │   ├── providers/           # CounterNotifier + LogNotifier + CounterState
│   │   ├── models/              # LogEntry data class
│   │   ├── routes/              # AppRoutes
│   │   ├── theme/               # AppTheme & Design System
│   │   ├── views/               # HomePage & CounterPage
│   │   └── widgets/             # Reusable Glassmorphism Components
│   ├── test/                    # Unit & Widget Tests لـ Riverpod
│   └── pubspec.yaml
├── preview/                     # معاينة الويب السريعة التفاعلية (HTML/JS)
│   └── preview.html
├── site/                        # الصفحة الرئيسية لبوابة المعاينة (GitHub Pages)
│   └── index.html
├── setup.bat                    # سكربت الإعداد التلقائي (Windows)
├── run_getx.bat                 # سكربت تشغيل نسخة GetX
├── run_riverpod.bat             # سكربت تشغيل نسخة Riverpod
├── test_all.bat                 # سكربت تشغيل كافة الاختبارات
└── README.md
```

---

## 🚀 التشغيل والإعداد المحلي

### 🖥️ باستخدام السكربتات التلقائية (Windows - الأسرع)

1. **الإعداد الأولي:**
   انقر مرتين على `setup.bat` (يقوم بتوليد مجلدات المنصات وتحميل الحزم لكلا المشروعين).

2. **التشغيل:**
   - لتشغيل نسخة **GetX**: انقر مرتين على `run_getx.bat`.
   - لتشغيل نسخة **Riverpod**: انقر مرتين على `run_riverpod.bat`.

3. **تشغيل الاختبارات:**
   انقر مرتين على `test_all.bat` لتشغيل كافة اختبارات الوحدة والواجهات في المجلدين.

---

### 🛠️ التشغيل اليدوي (Manual Setup)

إذا كنت تفضل استخدام أسطر الأوامر:

#### 1. تشغيل نسخة GetX:
```bash
cd getx_counter
flutter pub get
flutter run
```

#### 2. تشغيل نسخة Riverpod:
```bash
cd riverpod_counter
flutter pub get
flutter run
```

---

## 🧪 الاختبارات والجودة

يحتوي كلا المشروعين على تغطية اختبارية تشمل:

* 🧠 **اختبارات الوحدة (Unit Tests):**
  * اختبار منطق زيادة وإنقاص وتصفير العدّاد.
  * اختبار خطوة العد التفاعلية.
  * اختبار تشغيل وإيقاف وإعادة ضبط المؤقت.
  * اختبار مراقبة وتسجيل دورة الحياة عند الإتلاف والبدء.
* 👁️ **اختبارات الواجهات والتنقل (Widget Tests):**
  * اختبار الانتقال بين شاشة المختبر الرئيسية وشاشة العداد.
  * التاكد من ظهور وتحديث كروت السجل والـ Log.

للتأكد من نجاح كل الاختبارات يدوياً:
```bash
cd getx_counter && flutter test
cd ../riverpod_counter && flutter test
```

---

## 🌐 النشر والتكامل المستمر (CI/CD)

المشروع مجهز بالكامل بملف **GitHub Actions Workflow** يقع في `.github/workflows/deploy.yml`.

عند إجراء أي `push` إلى الفرع الرئيسي `main`:
1. يتم بناء تطبيق **GetX Web** تلقائياً.
2. يتم بناء تطبيق **Riverpod Web** تلقائياً.
3. يتم تجميع التطبيقين وبوابة المعاينة ونشرها على **GitHub Pages**.

> **رابط المعاينة المباشرة للمشروع:**
> 🔗 [https://khalid711kh.github.io/flutter-counter-getx-vs-riverpod/](https://khalid711kh.github.io/flutter-counter-getx-vs-riverpod/)

---

## 👤 إعداد وتطوير

* **إعداد الطالب:** خالد نصر الطهيف
* **الإشراف:** م. معاذ جابر
* **الكلية/التخصص:** تقنية المعلومات - IT (المستوى الرابع / الترم الثاني)
* **الترخيص:** هذا المشروع متاح تحت رخصة [MIT License](LICENSE).

---

<div align="center">
  <sub>تم تطوير هذا المشروع كنموذج عملي لتوضيح أفضل الممارسات في إدارة الحالة ودورة الحياة في تطبيقات Flutter.</sub>
</div>
