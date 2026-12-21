# ⏱️ العداد التفاعلي — GetX مقابل Riverpod 2.x

نفس تطبيق **العداد التفاعلي** (تحكم كامل + مؤقت قابل للإيقاف + تحليل دورة الحياة) مُنفَّذ **مرتين كاملتين** بأسلوبين حديثين لإدارة الحالة.

**إعداد الطالب:** خالد نصر الطهيف

| المجلد | الأسلوب | الحزمة |
|---|---|---|
| [`getx_counter/`](getx_counter) | `GetxController` + `Obx` | `get` |
| [`riverpod_counter/`](riverpod_counter) | `Notifier` + `ConsumerWidget` (Riverpod 2.x) | `flutter_riverpod` |

## ✅ تطابق النسختين

النسختان **متطابقتان** في الواجهة (نفس الألوان والتخطيط والنصوص والشاشات) وفي السلوك (نفس العدّاد والمؤقت والخلفية والسجل)، ولا يختلف سوى **طبقة إدارة الحالة** وشارة اسم الإطار أعلى الشاشة. الملفات التالية **مطابقة حرفياً** في المجلدين: `widgets/` و`models/` و`theme/`.

## ✨ مزايا التطبيق (في النسختين)

**شاشتان:**

1. **الرئيسية (مختبر دورة الحياة):** شرح خطوات التجربة + زر فتح العداد + **سجل الأحداث المباشر** + التحليل.
2. **العداد:** زيادة/إنقاص/تصفير مع **الخطوة** (1 / 5 / 10) + **مؤقت** يزيد العداد كل ثانية مع **بدء وإيقاف مؤقت وضبط** + حالة التطبيق + السجل + زر «إتلاف وإعادة إنشاء».

**دورة الحياة الحقيقية:** فتح شاشة العداد ينشئ المتحكم/المزوّد، والرجوع منها **يتلفه فعلاً** (GetX: Binding يحذف المتحكم ← `onClose` · Riverpod: `autoDispose` ← `ref.onDispose`). السجل يبقى على الشاشة الرئيسية فترى الحدث بعد الرجوع.

**مراقبة حالة التطبيق** (`resumed / inactive / paused / hidden / detached`): يتوقف المؤقت تلقائياً في الخلفية ويستأنف عند العودة.

**اختبارات:** اختبارات وحدة لمنطق العدّاد والمؤقت والخلفية ودورة الحياة + اختبار واجهة للتنقل (في كل مشروع داخل `test/`).

## 🔬 تحليل دورة الحياة: مقارنة

| المرحلة | GetX | Riverpod 2.x |
|---|---|---|
| إنشاء الحالة | `onInit()` عند `Get.put` | `build()` عند أول قراءة للمزوّد |
| بعد أول إطار | `onReady()` | لا يوجد مقابل مباشر → `addPostFrameCallback` |
| الإتلاف | `onClose()` عند `Get.delete` أو مغادرة المسار | `ref.onDispose(...)` عند `invalidate` أو خروج آخر مستمع (autoDispose) |
| إعادة الإنشاء | `Get.delete` ثم `Get.put` | `ref.invalidate(provider)` ← يعيد `build()` |
| الإتلاف التلقائي | Binding + `Get.lazyPut` يحذفه عند مغادرة الشاشة | `NotifierProvider.autoDispose` يتلفه عند زوال آخر مستمع |
| إعادة بناء الواجهة | `Obx` يتتبع `.obs` داخله تلقائياً | `ref.watch` (و`select` لحصر التغيير) داخل `ConsumerWidget` |
| الحالة | متغيرات تفاعلية قابلة للتعديل `RxInt` ... | كائن **غير قابل للتعديل** `CounterState` + `copyWith` |
| الاعتمادية | `Get.find` (محدد مواقع خدمات) | `ref.read/watch` (حقن اعتمادية صريح ومُختبَر) |
| مراقبة التطبيق | `with WidgetsBindingObserver` داخل المتحكم | `with WidgetsBindingObserver` داخل الـNotifier |

**ملاحظات تحليلية:**
1. كلا الأسلوبين **يجب** أن ينظّف المؤقت والمراقب عند الإتلاف (`onClose` / `ref.onDispose`) وإلا حدث تسريب ذاكرة.
2. في Riverpod لا يجوز تعديل مزوّد آخر أثناء `build` أو الإتلاف، لذلك يكتب السجل عبر `Future.microtask`.
3. في Riverpod حقول الـNotifier لا تكون `late final` لأن `build` قد تُستدعى أكثر من مرة.
4. `Obx` في GetX يفرض قراءة متغير `.obs` واحد على الأقل داخل الـbuilder.

## 👀 المعاينة

افتح `preview/preview.html` في أي متصفح لتجربة النسختين (GetX / Riverpod) بدون تثبيت فلاتر، مع زر «محاكاة الخلفية» لرؤية إيقاف المؤقت التلقائي.

## ▶️ التشغيل المحلي

**ويندوز (الأسهل):** انقر مرتين على `setup.bat` مرة واحدة (يولّد مجلدات المنصات ويحمّل الحزم)، ثم `run_getx.bat` أو `run_riverpod.bat`. وللتحقق من كل شيء: `test_all.bat`.

**يدوياً:**

```bash
cd getx_counter        # أو riverpod_counter
flutter create . --project-name getx_counter   # مرة واحدة (أو riverpod_counter)
flutter pub get
flutter run
flutter test           # الاختبارات
```

> بعد `setup` ستظهر مجلدات `android/` و`web/`...؛ **أضفها إلى الـcommit** لتعمل النسخة المستنسخة مباشرة.

## 🚀 الرفع على GitHub والنشر التلقائي

```bash
git init
git add .
git commit -m "Counter app: GetX and Riverpod implementations"
git branch -M main
git remote add origin https://github.com/<USERNAME>/<REPO>.git
git push -u origin main
```

ثم: **Settings → Pages → Source: GitHub Actions**. بعد انتهاء الـWorkflow:

- الصفحة الرئيسية: `https://<USERNAME>.github.io/<REPO>/`
- GetX: `.../getx/`  ·  Riverpod: `.../riverpod/`
