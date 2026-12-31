# Final QA report template

The report itself is delivered in **Persian** (the user-facing output), one
section per panel, and contains only observations from this run. The Persian
skeleton under "Report structure" is an **intentional user-facing output
message template**; keep it in Persian and do not translate it.

## Bug severity

| Severity | Definition |
|---|---|
| Critical | Insecure session/auth, data loss, blank page, 500 error, broken core action, permission leak |
| Medium | Broken or incomplete form/CRUD, wrong error message, broken filter/search/pagination, serious responsive defect, recorded network error with user impact |
| Minor | Visual defect, untranslated text, broken icon/image, misalignment, small horizontal scroll |

## Report structure (Persian output)

```markdown
# گزارش QA پنل <نام پنل>

## ۱. خلاصهٔ وضعیت
- تعداد صفحات تست‌شده: N
- تعداد تست‌های موفق: N
- تعداد باگ‌ها: N (بحرانی: N / متوسط: N / جزئی: N)
- محدودیت‌های اجرا: (صفحات not-run، بخش‌های skipped و دلیل)

## ۲. جدول وضعیت صفحات و منوها
| صفحه | مسیر | وضعیت (200/...) | دسکتاپ | تبلت | موبایل | یادداشت |
|---|---|---|---|---|---|---|

## ۳. نتایج تست امکانات و CRUD
| بخش | منفی (فرم خالی/فرمت غلط) | ایجاد | مشاهده | ویرایش | حذف | پاک‌سازی | یادداشت |
|---|---|---|---|---|---|---|---|

## ۴. کنسول و شبکه
| صفحه | نوع | متن خطا / متد و مسیر API | کد وضعیت | شدت | جفت‌شده با باگ |
|---|---|---|---|---|---|

## ۵. فهرست باگ‌ها
| # | عنوان | شدت | صفحه | سایز نمایشگر | مراحل بازتولید | خطای کنسول/شبکه |
|---|---|---|---|---|---|---|

### جزئیات باگ‌ها
#### BUG-01 — <عنوان> (<شدت>)
- صفحه:
- سایز نمایشگر:
- مراحل بازتولید:
  1.
  2.
- نتیجهٔ مورد انتظار:
- نتیجهٔ مشاهده‌شده:
- خطای کنسول/شبکه:
- شاهد: (توضیح اسکرین‌شات یا اسنپ‌شات، بدون داده حساس)

## ۶. داده‌های باقی‌مانده و پاک‌سازی
| شناسه | پنل/بخش | وضعیت پاک‌سازی | دلیل باقی‌ماندن |
|---|---|---|---|
```

## Recording rules

- A page that was not opened or not tested: `not-run` with a reason; never mark it passed.
- For every responsive bug, write the exact viewport size.
- No password, token, cookie, auth header, or personal data in the report.
- If Playwright MCP or run access was unavailable, state that explicitly in the
  summary and fabricate no results.
