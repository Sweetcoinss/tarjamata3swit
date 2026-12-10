SWAT 4 - حزمة التعريب العربي الكاملة
=====================================

محتويات الحزمة
--------------
Content\System\   ملفات الترجمة والواجهات المعدّلة (UTF-16LE)
Content\Textures\SwatFonts.ara_utx   حزمة الخط العربي (مولّدة بنطاق يشمل الحروف العربية والتشكيل)
Install.ps1       سكربت تثبيت مع نسخ احتياطي تلقائي
README_AR.txt     هذا الملف

ملفات System المعدّلة: ‏SwatGui.ini، TrainingText.ini، ObjectiveSpecs.ini،
Leadership.ini، PlayerInterface_Command_SP/MP.ini، GuiBase.ini، Swat4.ini
ملفات الترجمة الجديدة (.ara): ‏SwatGui.ara، transient.ara (واجهات + أوامر HUD + شروحات + إحاطات مهام 14 كاملة)،
SwatEquipment.ara، SwatAmmo.ara، SwatProcedures.ara، SwatProtectiveEquipment.ara،
SwatGame.ara، Engine.ara، Window.ara، IpDrv.ara، Core.ara، Startup.ara،
Editor.ara، ScriptCompiler.ara، D3DDrv.ara، ALAudio.ara، GUI.ara، UWeb.ara،
CreateLocalizationPackage.ara، Swat4.ara، Swat4DedicatedServer.ara،
SwatEd.ara، swat_splashscene.ara، ObjectiveSpecs.ara

المتطلبات
--------
- نفس نسخة اللعبة: SWAT 4 ‏v1.0 (Build 31973) بمجلد Content مطابق (المجلد الذي يحتوي System وTextures وMaps).
- ويندوز.
- مهم: مجلد التثبيت على الكمبيوتر الآخر يجب أن يحتوي الحزمة SwatFonts.ara_utx بجانب SwatFonts.utx الأصلي في Content\Textures - لا تحذف الأصلي.

التثبيت (الطريقة التلقائية)
---------------------------
1. فك ضغط ملف ZIP في أي مكان.
2. افتح PowerShell في مجلد الحزمة وشغّل:
   powershell -ExecutionPolicy Bypass -File .\Install.ps1 -ContentPath "C:\Path\To\SWAT4\Content"
   استبدل المسار بمسار مجلد Content في لعبتك على الكمبيوتر الآخر.
3. السكربت ينسخ احتياطياً الملفات المستبدلة أولاً في Backup_before_arabic ثم ينسخ ملفات الترجمة.
4. شغّل Swat4.exe من Content\System - عند حوار فحص العتاد اضغط Yes.
   ملف Swat4.ini المرفق مضبوط على اللغة العربية (Language=ara) وبنافذة 1024x768 (StartupFullscreen=False).
   لملء الشاشة غيّر StartupFullscreen=True في Swat4.ini على الكمبيوتر الهدف.

التثبيت اليدوي
--------------
انسخ محتويات مجلد Content في الحزمة فوق مجلد Content في لعبتك (استبدل عند السؤال)، بعد أخذ نسخة احتياطية من مجلد System الأصلي.

إلغاء التثبيت / الرجوع
----------------------
استرجع الملفات من مجلد Backup_before_arabic الذي أنشأه سكربت التثبيت، واحذف ملفات .ara وحزمة SwatFonts.ara_utx.

ملاحظات
-------
- التعريب يشمل: القائمة الرئيسية، كل الشاشات (إعدادات، حملة، تجهيز، إحاطة مهام، ملخص، خوادم)، أوامر HUD، شروحات التدريب، أهداف ونقاط التقييم، أوصاف الأسلحة والذخيرة والدروع، ورسائل النظام.
- بقيت كما هي عن قصد: أسماء العلم، الأرقام، أسماء موديلات الأسلحة (Nova Pump…), PING/LAN/SWAT، ومعرّفات داخلية (ListNames وأسماء الأوامر) لأن ترجمتها تكسر القوائم.
- الخط المرفق مولّد بنطاق Unicode ‏0020-007E + 0600-06FF + FE70-FEFF ليشمل الحروف العربية المشكّلة والتشكيل.
