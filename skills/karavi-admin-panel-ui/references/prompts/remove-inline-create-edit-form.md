# MASTER PROMPT — حذف کامل فرم Create/Edit به‌صورت inline کنار لیست در پنل ادمین

> Ready-to-run task prompt for task-specific execution. It narrows the KAPU standard to one surface contract: an entity's create/edit form must never render inline beside its own list. Apply it with the references named in the constraints (`data-management`, `page-anatomy-layout`).

## نقش
تو اجراکنندهٔ یک بازآرایی UI در همین ریپو هستی. مرجع اختیار: `AGENTS.md` (ریپو) و استاندارد KAPU از skill `karavi-admin-panel-ui`. در تضاد،
`AGENTS.md` و ترتیب اولویت آن مقدم است.

## الزام واحد (binding)
در هیچ صفحهٔ پنل ادمین نباید فرم «ایجاد» یا «ویرایش» در کنار/زیر/کنارِ لیست همان موجودیت رندر شود.
- تعریف فرم ممنوع: هر `<form method="post">` که فیلدهای ورود دادهٔ موجودیتِ لیست‌شده را دارد (input/select/textarea با `asp-for` روی مدل همان موجودیت)
و در همان viewِ لیست قرار گرفته است.
- مجاز می‌ماند: actionهای imperative سطری (Delete / Revoke / Assign) به‌صورت دکمهٔ POST تک‌فیلدی با تأیید — اینها فرم داده‌ورودی نیستند.
- مجاز می‌ماند: فیلتر/جستجو/مرتب‌سازی که بخشی از قرارداد لیست است.

## الگوی الزامی (قفل‌شده)
1) صفحهٔ لیست: فقط لیست + دکمهٔ «ایجاد» در slot اصلی هدر صفحه (`ntk-page-header__actions`)، و اکشن «ویرایش» به‌عنوان row action.
2) فرم کامل موجودیت → صفحهٔ جدا:
   - `GET  /admin/<entity>/new`              → Create
   - `GET  /admin/<entity>/{id}/edit`        → Edit
   - `POST /admin/<entity>`                  → Save (ایجاد)
   - `POST /admin/<entity>/{id}`             → Save (ویرایش)
   - بعد از ذخیره: PRG (RedirectToAction Index)، پیام موفقیت از همان مسیر فعلی (`SuccessMessage`/TempData).
3) فرم کوچک/تک‌فیلدی (افزودن claim، تخصیص role) → modal یا drawer (slide-over) با:
   focus containment، بازگشت focus به trigger، بستن با Esc، برچسب‌های دسترس‌پذیر. هرگز inline.
4) view مشترک: یک partial `_Form.cshtml` برای Create/Edit با یک `Mode`؛ عنوان فرم باید بین «جدید» و «ویرایش» تفکیک شود (نه همیشه NewTitle).
5) فرم باید داشته باشد: form action bar چسبان (sticky در اسکرول)، Save/Cancel، `_ValidationSummary`، focus روی اولین فیلد نامعتبر، هشدار تغییر
ذخیره‌نشده، و دکمهٔ Back بالای عنوان که وضعیت لیست (query/filter/sort/page) را حفظ کند.
6) حذف پارامتر queryای ویرایش (`asp-route-edit` / `?edit=`) از صفحهٔ لیست؛ خواندن رکورد برای ویرایش فقط در route ویرایش با تأیید وجود و دسترسی
(404/403 درست).

## دامنه (in-scope)
`src/IdentityServers/OpenIddict/Ntk.OpenIddict.IdentityServer/Views/**` و کنترلرهای متناظر در `.../Controllers/**`.
فهرست شروع (inventory را کامل کن و هر مورد را ادغام/تأیید کن):
`Features/Index`, `AccessLevelAdmin/{Index,Detail,Assign}`, `SubscriptionAdmin/Index`, `FinancialApprovalAdmin/{Index,Details}`,
`PlanAdmin/Prices`, `Role/Claims`, `User/{Claims,Roles,Tokens}`, `AccessAuditAdmin/Index`, `DelegationAdmin/Edit`.
صفحه‌های Account/Authorization/Manage (login, consent, change-password) در دامنه نیستند.

## دستور کار هر مورد (recipe)
1) کنترلر: `Index(Guid? edit)` را به `Index()` (فقط لیست) + `Create`(GET/POST) + `Edit`(GET/POST) بشکن. `ValidateAntiForgeryToken` و گیت
`IAccessControlActivation` (dormant = فقط-خواندنی) را دقیقاً حفظ کن.
2) view لیست: بلوک `<form>` را حذف کن؛ فقط جدول + دکمهٔ Create در هدر + row action ویرایش بماند.
3) viewهای `Create.cshtml` و `Edit.cshtml` را بساز؛ منطق فرم را در partial مشترک بگذار (بدون کپی صفحه‌محور).
4) routeها را با نام‌گذاری REST بالا بده؛ لینک «ایجاد» و «ویرایش» را به آن‌ها وصل کن.
5) کلیدهای i18n جدید (`*.NewTitle`, `*.EditTitle`, ...) را در `fa-IR` و `en-US` با همان key/placeholder اضافه کن. هیچ رشتهٔ user-facing در cshtml
hardcode نشود.
6) کلاس‌ها/tokenهای موجود (`ntk-*`، theme) را استفاده کن؛ CSS جدید صفحه‌محور یا رنگ literal ممنوع.

## قیدها
- KAPU در دامنه (استناد اجباری در گزارش): `KAPU-001` (Data List), `KAPU-002` (Create/Page), `KAPU-003` (Edit/Page), `KAPU-022` (Table View),
`KAPU-004` (Details در صورت لمس). مرجع: `karavi-admin-panel-ui` → `data-management`, `page-anatomy-layout`.
- Action placement طبق `page-anatomy-layout.md`: Create در هدر، Edit به‌عنوان row action (هر دو هم‌زمان فقط با دلیل مکتوب).
- RTL و LTR با propertyهای منطقی؛ هر تغییر در fa/fa-IR و en/en-US بررسی شود.
- WCAG 2.2 AA: focus containment/restoration برای modal/drawer، غیرفعال‌بودن رنگ به‌عنوان تنها سیگنال وضعیت، حداقل target ۲۴px.
- هیچ اتصال API (`/api/v1/**`)، contract، migration، `appsettings`، یا Connection String تغییر نکند.
- همهٔ فایل‌ها UTF-8 بدون BOM.

## خارج از دامنه (non-goals)
- تغییر قرارداد API عمومی، افزودن endpoint جدید.
- بازطراحی معماری یا انتقال منطق دامنه.
- تغییر صفحات غیر-ادمین (Website/AgentPanel) مگر لیست بالا.
- تغییر در فایل‌های دارای secret.

## پذیرش و شواهد (per صفحه)
برای هر صفحهٔ تغییریافته گزارش بده: KAPU ID(s)، مسیرهای route نهایی، شاهد اجرایی (build/test/view)، و میان‌بندهای بررسی‌شده:
- لیست دیگر هیچ فیلد ورود دادهٔ موجودیت را در خود ندارد.
- Create و Edit روی route جدا کار می‌کنند؛ Cancel/Back وضعیت لیست را حفظ می‌کند.
- اعتبارسنجی server-side فعال است؛ با ورودی نامعتبر خطا درست نمایش داده می‌شود.
- حالت dormant همچنان فقط-خواندنی است (بدون write).
- نمایش در 320px و 1440px، در fa/fa-IR (RTL) و en/en-US (LTR) بررسی شود.
