# بريسيت T2050 / Windows 7 — تشغيل SWAT 4 بسلاسة على الجهاز القديم

> هذا المجلد مخصص لجهاز آخر بمعالج Intel Core Duo ‏**T2050** (نواتان Yonah بسرعة 1.73GHz، ‏FSB ‏533MHz) مع شريحة ‏Mobile 945GM وكرت مدمج ‏Intel GMA 950 بذاكرة مشتركة مع الرام.
> يوصى بشدة بـ **Windows 7 ‏32-bit** على هذا الجهاز (تعريفات أثبت وأخف، واللعبة 32-bit أصلاً).

---

## 1) تعريفات الجهاز (Drivers) — من البحث الرسمي

### كرت الشاشة GMA 950 (الأهم للعبة)
- **الاسم:** Intel Graphics Media Accelerator Driver for Windows 7
- **الإصدار (32-bit):** ‏15.12.75.4.1930 ‏(8.15.10.1930) — بتاريخ 02/10/2009
- **الإصدار (64-bit):** ‏15.12.75.4.64.1930 ‏(8.15.10.1930) — بتاريخ 20/10/2009
- **الصفحة الرسمية للتنزيل (EXE):** https://www.intel.com/content/www/us/en/download/19533/intel-graphics-media-accelerator-driver-for-windows-7-exe.html
- **صفحة دعم Mobile 945GM الرسمية (فيها نسختا 32/64):** https://www.intel.com/content/www/us/en/support/products/81509/graphics/legacy-graphics/graphics-drivers-for-mobile-intel-945gm-express-chipset-family.html
- GMA 950 يدعم DirectX 9.0c وتسريع عتاد + Vertex Shader 3.0 على ويندوز 7/Aero بهذا التعريف.
- **التثبيت اليدوي عند الفشل:** مدير الأجهزة (Device Manager) ← Display adapters ← كليك يمين على Intel Graphics ← Update Driver ← Browse my computer ← Let me pick ← Have Disk ← اختر مجلد `Graphics` المستخرج وملف ‏`igdlh` (أو ‏`igdlh64` للـ64) ← Next ← إعادة تشغيل.

### الشريحة (Chipset 945GM)
- ويندوز 7 المدمج يكفي غالباً. إذا ظهرت أجهزة PCI مجهولة بعلامة تعجب: ثبّت Intel Chipset Device Software من صفحة دعم الشركة المصنعة للحاسوب نفسه (Dell/HP/Lenovo...) حسب موديل اللابتوب بالضبط، نسخة Windows 7 ‏32-bit.

### الصوت والشبكة (LAN/WiFi)
- هذه تعتمد على **موديل اللابتوب بالضبط** (ADI/Sigmatel أو Realtek أو Conexant للصوت؛ Intel/Broadcom/Atheros للواي فاي) ولا تُستنتج من المعالج وحده.
- الطريقة: من صفحة دعم الشركة المصنعة أدخل رقم الموديل/‏Service Tag وحمّل تعريفات Windows 7 ‏32-bit للصوت والشبكة، أو من تحديث ويندوز الاختياري (Optional updates) في لوحة التحكم.

### DirectX
- اللعبة تحتاج ملفات DirectX 9.0c القديمة (‏d3dx9_*.dll) غير الموجودة في مجلد اللعبة. إذا ظهر خطأ DLL عند التشغيل ثبّت **DirectX End-User Runtimes (June 2010)** من موقع مايكروسوفت الرسمي (ابحث عن الاسم بالإنكليزية في محرك البحث، هو التحديث الرسمي الأخير لـDX9).
- مكتبات VC++‎ اللازمة للعبة موجودة أصلاً داخل مجلد System (‏MFC71/msvcp71).

### ترتيب التثبيت على الجهاز الآخر
1. الشريحة (إن لزم) ← إعادة تشغيل
2. كرت الشاشة GMA 950 ← إعادة تشغيل
3. الصوت ثم الشبكة/الواي فاي
4. DirectX June 2010 (إن ظهر خطأ DLL)
5. انسخ حزمة الترجمة العربية ثم ملف البريسيت هذا (القسم التالي)
6. شغّل اللعبة وجرّب (أول تشغيل عند حوار العتاد اضغط Yes)

---

## 2) بريسيت اللعبة لهذا الجهاز (`Swat4.ini` في هذا المجلد)

نسخة من إعدادات الترجمة العربية (`Language=ara` محفوظة) مخففة خصيصاً لـT2050/GMA950 — التغييرات (32 تغييراً، كلها مفاتيح موجودة أصلاً في الملف):
- **الدقة:** ‏800×600 (نافذة وملء شاشة) بدل 1024×768، وملء شاشة عند البدء (`StartupFullscreen=True`) لأداء أفضل من النافذة تحت DWM.
- **التفاصيل:** ‏`RenderDetail=1` (Low)، وكل تفاصيل التكستشر (واجهة/تضاريس/أسلحة/لاعبون/عالم/RenderMap/Lightmap) إلى ‏Low.
- **إضاءة:** ‏`NoLighting=True` + ‏`NoDynamicLights=True` — أكبر مكسب سرعة على GMA950، مقابل إضاءة أفلط (Trade-off مقصود).
- **مؤثرات مكلفة أُطفئت:** ‏Decals، ‏Coronas، ‏DecoLayers، ‏Projectors، ‏ScreenFlashes.
- **تكستشر:** إطفاء DetailTextures وTrilinear وCubemaps، وتفعيل ‏16-bit textures + ‏16-bit framebuffer (توفير ذاكرة شاشة مشتركة).
- **صوت:** قنوات 32 ← 16، ‏LowQualitySound=On، إيقاف التخزين المسبق للصوت المتدفق.
- **معدل الإطار المستهدف لخفض التفاصيل التكيفي:** ‏35 ← 25.

### التطبيق
1. خذ نسخة من `Content\System\Swat4.ini` الحالي عندك (احتياط).
2. انسخ `Swat4.ini` من هذا المجلد فوقه في `Content\System\`.
3. شغّل اللعبة. للرجوع: استرجع النسخة الاحتياطية، أو غيّر `StartupFullscreen=True` إلى `False` للنافذة.

---

## 3) نصائح ويندوز 7 لهذا الجهاز
- خطة طاقة **High Performance** (لوحة التحكم ← Power Options).
- عطّل Aero/الشفافية أو اختر «Adjust for best performance» لخيارات الأداء المرئية — الـGMA950 يشارك الرام مع النظام.
- أغلق المتصفح والبرامج الخلفية أثناء اللعب، ودع ملف الصفحات (Pagefile) مُداراً من النظام.
- الرام الموصى به 2GB فأكثر (المنصة تدعم حتى 4GB DDR2؛ على 32-bit يظهر حوالي 3GB قابل للاستخدام).
- لا تستخدم تعريف 15.36 العام (لأجيال أحدث) — الصحيح لسلسلة 945 هو ‏15.12.75.4 أعلاه.
