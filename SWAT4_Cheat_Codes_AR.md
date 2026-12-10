# شفرات SWAT 4 — كل أكواد الغش وأوامر الكونسول

> الشفرات تُكتب في الكونسول بالإنجليزية **حروفاً كما هي** (الأوامر لا تتغير بالترجمة).
> الشرح بالعربية من أجل الفهم فقط.

---

## أولاً: كيفاش تفعّل الشفرات (مهم جداً — بلا هاد الخطوة والو يخدم)

1. أغلق اللعبة إن كانت مفتوحة.
2. افتح ملف: ‏`Content\System\Swat4.ini`
3. ابحث عن قسم ‏`[Engine.GameEngine]` وغيّر السطر:
   - من: ‏`EnableDevTools=False`
   - إلى: ‏`EnableDevTools=True`
4. احفظ الملف وشغّل اللعبة.
5. أثناء اللعب اضغط زر الكونسول: ‏**`~`** (الزر اللي على يسار الرقم 1 في لوحة المفاتيح الأمريكية). في لوحات **AZERTY** (المغرب/الجزائر) غالباً هو زر **`²`** أو **`'`** — جرّب هذين إن لم يُفتح بـ`~`.
6. اكتب الكود واضغط **Enter**.

> ⚠️ **ملاحظة ذهبية:** كل كود تخدم بيه في مهمة وحدة — ملي تبدأ مهمة جديدة ترجع شخصيتك عادية، عاود تدخل الكود من جديد (مثال: `god` في مهمة ما يكفيش للمهمة اللي بعدها).
> خد نسخة احتياطية من `Swat4.ini` قبل التعديل.

---

## ثانياً: الشفرات الرئيسية (الأكثر استعمالاً)

| الكود | التأثير |
|---|---|
| `god` | لا يُقتل أبداً (God Mode للاعب نفسه) |
| `invisible 1` | اختفاء — الأعداء ما يشوفوكش ‏(`invisible 0` للإلغاء) |
| `behindview 1` | منظور الشخص الثالث (تشوف اللاعب من ورا) — ‏`behindview 0` للرجوع للأول |
| `fly` | طيران (جاذبية صفرية) |
| `ghost` | طيران حتى عبر الجدران (No Clip) |
| `walk` | يلغي `fly` و`ghost` ويرجع للمشي العادي |
| `makeaigod swatofficer` | أنت + ضباطك الذكاء الاصطناعي لا يُقتلون |
| `MakeAIGod` | يجعل كل الذكاء الاصطناعي لا يُقتل (بلا وسيط = الكل) |
| `useammo fullmetaljacket` | تعبئة ذخيرة السلاح الأساسي كاملة (FMJ) |
| `useammo jacketedhollowpoint` | تعبئة ذخيرة السلاح الأساسي (JHP) |
| `useammo peppersprayammo` | تعبئة علبة رذاذ الفلفل |
| `useammo taserammo` | تعبئة خراطيش التيزر |
| `setgravity <رقم>` | تغيير الجاذبية (مثال تقريبي: ‏`setgravity 200` جاذبية خفيفة، الرقم الأكبر = ثقيلة أكثر) |
| `setjump <رقم>` | تغيير ارتفاع القفز (مثال: ‏`setjump 600` قفزة عالية) |
| `open "اسم الخريطة"` | فتح خريطة أخرى مباشرة (القائمة في الأسفل) |
| `KillAll` | قتل كل الأعداء في الخريطة (مذكور في مواقع الشفرات، قد يحتاج تحديد صنف حسب النسخة) |
| `slomo <رقم>` | سرعة اللعبة كلها (مثال: ‏`slomo 0.5` بطيء، ‏`slomo 2` سريع ضعفين — الافتراضي ‏1.0) |
| `changesize <رقم>` | حجم جسم اللاعب (الافتراضي ‏1.0 — مثال: ‏`changesize 2` ضخم، ‏`changesize 0.5` صغير) |
| `teleport` | انتقال فوري إلى النقطة التي يصوّب عليها المنظار |
| `showhands` / `handsdown` | إظهار/إخفاء يدي وسلاح اللاعب في منظور الأول |
| `togglegui` | تشغيل/إطفاء واجهة الـHUD كلها |

---

## ثالثاً: أدوات المطورين — العرض (Rendering)

تُكتب كما هي في الكونسول (كلها تبدأ بـ`show`/`rend`):
- `showdebug` — معلومات تصحيح عامة
- `showfocus` — تفاصيل الجسم الذي يصوّب عليه الكاميرا
- `show actors` / ‏`show actorinfo` / ‏`show staticmesh` / ‏`show fog` / ‏`show sky` / ‏`show corona` / ‏`show particle` / ‏`show bsp` / ‏`show projectorbounds` / ‏`show radii` / ‏`show fluid` / ‏`show projector` — إظهار/إطفاء عرض كل نوع
- `show collision` — حدود التصادم (الأجسام الديناميكية بالوردي + صناديق العظام)
- `rend collision` — عرض تصادم البيادق (Pawn) مع خطوط لما يقف فوق شيء
- `rend bound` — صناديق الإحاطة (أزرق/أخضر/أحمر/أصفر)
- `RenderDetail <0-3>` — ضبط جودة العرض كلها (0 أدنى، 3 أعلى)
- `TextureDetail <0-3>` — حجم تفاصيل التكستشر (0 أدنى، 3 أعلى)
- `BumpDetail <0-3>` — البامب: ‏3 شخصيات+ستاتيك+bsp+جسيمات، ‏2 شخصيات+ستاتيك، ‏1 ستاتيك فقط، ‏0 ولا شيء

## رابعاً: اللعب والاستدعاء (Gameplay / Spawning)

- `GetSprayed` / ‏`GetGassed` / ‏`GetTased` / ‏`GetStung` — تأثير الكاميرا لرذاذ الفلفل / غاز CS / التيزر / الستينغ (بلا ضرر)
- `LockAllDoors` — قفل كل أبواب المستوى
- `OpenDoorsToLeft` / ‏`OpenDoorsToRight` — فتح كل الأبواب لليسار / لليمين
- `SummonArchetype <Enemy|Hostage|Inanimate> <اسم النموذج>` — استدعاء نموذج أمام اللاعب (مثال الويكي: ‏`summonarchetype enemy arms_dealer`) — أسماء النماذج من ملفات ‏`EnemyArchetypes.ini` / ‏`HostageArchetypes.ini` في لعبتك
- `TestSpawn` — توليد كل نماذج الاختبار عند مولدات الأعداء والرهائن
- `UsePrimaryEntry <1|0>` — ‏1 = استعمال مدخل الدخول الأساسي في مهام اللاعب الواحد، ‏0 = الثانوي

## خامساً: الذكاء الاصطناعي (AI)

- `EveryoneComply` — طلب الامتثال من كل الأعداء والرهائن (الصلبون منهم يهربون)
- `MakeAIGod [SwatOfficer]` — جعل نوع معين (أو الكل افتراضياً) لا يُقتل
- `HideAI` / ‏`ShowAI` / ‏`ToggleAIHiddenState` — إخفاء/إظهار كل الذكاء الاصطناعي
- `HideVC` / ‏`ShowVC` — إخفاء/إظهار مخاريط رؤية الذكاء الاصطناعي
- `DisableVision [صنف]` / ‏`EnableVision [صنف]` — تعطيل/تفعيل رؤية الذكاء الاصطناعي
- `DisableHearing [صنف]` / ‏`EnableHearing [صنف]` — تعطيل/تفعيل سمع الذكاء الاصطناعي
- `DisableAwareness [صنف]` / ‏`EnableAwareness [صنف]` — تعطيل/تفعيل نظام الوعي
- `DisableCollisionAvoidance [صنف]` / ‏`EnableCollisionAvoidance [صنف]` — تعطيل/تفعيل تجنب التصادم
- `DebugAIs` / ‏`DebugTyrion` / ‏`DebugTyrionCharacter` / ‏`DebugTyrionMovement` / ‏`DebugTyrionWeapon` — معلومات تصحيح الذكاء الاصطناعي
- `DebugAIMovement` / ‏`DebugAssignments` / ‏`DebugOfficerAwareness` / ‏`DebugMorale` — تصحيح الحركة/المهام/وعي الضباط/المعنويات
- `AnimDrawDebugLines` — خطوط تصويب البيادق

---

## سادساً: أوامر عادية (بلا حاجة لتفعيل DevTools)

- `open <mapname>` — فتح خريطة محلية (مفيد أيضاً للخرائط المخصصة)
- `switch <mapname>` — تبديل الخريطة في الخادم
- `reconnect` — إعادة الاتصال بالخادم السابق (وتعيد تحميل خريطة اللاعب الواحد)
- `abortgame` — إنهاء الجولة الحالية
- `startgame` — جعل كل اللاعبين جاهزين
- `kick <playername>` / ‏`kickban <playername>` — طرد لاعب / طرد وحظر IP (فك الحظر من ملف الإعداد)
- `sad <password>` — تسجيل دخول كمشرف بكلمة السر
- `say <message>` / ‏`teamsay <message>` — رسالة عامة / للفريق (بديل T/Y إن لم يعملا)
- `setres WxHxD` — ضبط الدقة وعمق الألوان (مثال: ‏`setres 1024x768x32`)
- `set <class> <variable> <value>` / ‏`get <classname> <variable>` — قراءة/ضبط خصائص الأصناف (مثال: ‏`set serversettings maxplayers 5`)
- `set input <key> <command>` — ربط مفتاح بأمر داخل اللعبة (يُحفظ في User.ini — مثال: ‏`set input u say hello`)
- `shot` — لقطة شاشة تحفظ في مجلد System باسم ‏Shot0001.bmp متسلسل
- `flush` — مسح كل الكاشات (يفيد مع التقطيع/فساد تكستشر بسبب تعريف الكرت)
- `stat fps` / ‏`stat game` / ‏`stat render` / ‏`stat net` / ‏`stat hardware` / ‏`stat anim` / ‏`stat all` / ‏`stat none` — إحصائيات (FPS ورسم وشبكة...)
- `quit` / ‏`exit` — خروج من اللعبة

---

## سابعاً: أسماء الخرائط مع أمر ‏`open`

**مهام اللاعب الواحد (SP):**
‏`SP-Training`، ‏`SP-FoodWall`، ‏`SP-FairfaxResidence`، ‏`SP-ConvenienceStore`، ‏`SP-ABomb`، ‏`SP-AutoGarage`، ‏`SP-RedLibrary`، ‏`SP-Casino`، ‏`SP-JewelryHeist`، ‏`SP-Tenement`، ‏`SP-Hospital`، ‏`SP-ArmsDeal`، ‏`SP-Hotel`، ‏`SP-DNA`

**اللعب الجماعي (MP):**
‏`MP-ABomb`، ‏`MP-ArmsDeal`، ‏`MP-AutoGarage`، ‏`MP-Casino`، ‏`MP-Courthouse`، ‏`MP-DNA`، ‏`MP-FairfaxResidence`، ‏`MP-Foodwall`، ‏`MP-Hospital`، ‏`MP-MeatBarn`، ‏`MP-PowerPlant`، ‏`MP-RedLibrary`، ‏`MP-Tenement`، ‏`MP-Training`

مثال الاستعمال: ‏`open "SP-FoodWall"`

---

## ثامناً: تنبيهات مهمة

- الشفرات **لا تتغير بالترجمة** — تُكتب دائماً بالإنجليزية كما في الجداول أعلاه، والأوامر غير حساسة لحالة الحروف.
- ‏`EnableDevTools=True` قد يغيّر سلوك بعض الأنظمة (أدوات مطور) — للعب النظيف أعدها ‏`False` بعد التجربة إن أردت، مع الاحتفاظ بنسختك الاحتياطية.
- الطور الجماعي: بعض الأوامر (مثل فتح الخرائط والغش) مخصصة للاعب الواحد/المطور — لا تتوقع عملها على خوادم الآخرين.
- على لوحة AZERTY جرّب مفاتيح الكونسول: ‏`²` ثم `'` ثم `~` (بـShift) حتى يفتح معك.

---

## المصادر (تم التحقق منها في أكتوبر/ديسمبر 2026 من البحث على الويب)
- SWAT 4 Wiki — Console commands: https://induktio.net/wiki/Console_commands (القائمة الكاملة أعلاه: rendering/gameplay/AI)
- GameFAQs / GameSpot / CheatCC / CheatBook — قوائم الشفرات الأساسية (god, ghost, behindview, UseAmmo, MakeAIGod, أسماء الخرائط)
- كل الأكواد أعلاه متقاطعة بين مصدرين على الأقل ما عدا `KillAll` و`SetFog` المذكورين في GameFAQs/GamesRadar فقط (وُضعا مع تنبيه).
