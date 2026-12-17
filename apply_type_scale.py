#!/usr/bin/env python3
"""
apply_type_scale.py
بيطبّق سلم الأحجام والخطوط على كل ملفات lib/ في مشروع فلاتر:

  عنوان الشاشة   20 - 24   Cairo Bold
  عنوان الكارت   16 - 18   Cairo Bold / SemiBold
  النص الأساسي   13 - 15   Tajawal Regular / Medium
  الشارات والمساعد 11 - 12   Cairo Medium

الاستخدام (من فولدر المشروع اللي فيه pubspec.yaml):
  python apply_type_scale.py --dry-run     # معاينة بس من غير تعديل
  python apply_type_scale.py               # تطبيق (وبياخد نسخة احتياطية الأول)

التعديلات آمنة للكومبايل: بيغيّر أرقام fontSize بس، وبيضيف
fontFamily: 'Tajawal' جوه TextStyle(...) اللي حجمها بين 13 و15 بس،
وبيبدّل AppColors.textDark بـ AppColors.textBlack في شاشات البداية
(Onboarding / تسجيل الدخول / الشروط / بيانات الصحة).
"""
import re
import shutil
import sys
from pathlib import Path

BODY_FAMILY = "Tajawal"
BACKUP_DIR = "lib_backup_before_type_scale"

# شاشات الموجة الأولى: عناوينها أسود (#000000) في التصميم
BLACK_TEXT_PATHS = [
    "features/onboarding/",
    "features/auth/",
    "features/splash/",
    "features/profile/health_profile_screen.dart",
    "features/profile/widgets/profile_style.dart",
    "features/profile/widgets/profile_text_field.dart",
    "features/profile/widgets/profile_date_field.dart",
    "features/profile/widgets/gender_toggle.dart",
    "features/profile/widgets/disease_chips.dart",
    "shared/widgets/custom_text_field.dart",
    "shared/widgets/phone_field.dart",
    "shared/widgets/auth_toggle.dart",
    "shared/widgets/otp_field.dart",
    "shared/widgets/selectable_chip.dart",
]

FONT_SIZE = re.compile(r"fontSize:\s*(\d+(?:\.\d+)?)(?=\s*[,)])")
TEXT_STYLE = re.compile(r"(?<![A-Za-z0-9_])TextStyle\(")


def snap_size(value: float) -> int:
    """بيحوّل أي حجم لأقرب قيمة في سلم الأحجام."""
    if value >= 24.5:
        return 24
    if value >= 18.5:                      # عناوين الشاشات 20 - 24
        return min(24, max(20, int(value + 0.5)))
    if value >= 15.5:                      # عناوين الكروت 16 - 18
        return min(18, max(16, int(value + 0.5)))
    if value >= 12.5:                      # النص الأساسي 13 - 15
        return min(15, max(13, int(value + 0.5)))
    return 11 if value <= 11.25 else 12    # الشارات 11 - 12


def match_paren(text: str, open_idx: int) -> int:
    """بيرجّع مكان القوس اللي بيقفل القوس المفتوح (بيتجاهل اللي جوه النصوص)."""
    depth, i, n = 0, open_idx, len(text)
    quote = None
    while i < n:
        ch = text[i]
        if quote:
            if ch == "\\":
                i += 2
                continue
            if ch == quote:
                quote = None
        elif ch in ("'", '"'):
            quote = ch
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return -1


def text_style_spans(text: str):
    spans = []
    for m in TEXT_STYLE.finditer(text):
        open_idx = m.end() - 1
        close_idx = match_paren(text, open_idx)
        if close_idx != -1:
            spans.append((open_idx, close_idx))
    return spans


def process(text: str):
    spans = text_style_spans(text)
    edits = []
    for m in FONT_SIZE.finditer(text):
        old = float(m.group(1))
        new = snap_size(old)
        span = next((s for s in spans if s[0] < m.start() < s[1]), None)
        replacement = f"fontSize: {new}"
        if span is not None and 13 <= new <= 15:
            body = text[span[0]:span[1]]
            if "fontFamily:" not in body:
                replacement += f", fontFamily: '{BODY_FAMILY}'"
        edits.append((m.start(), m.end(), replacement, old, new))
    for start, end, rep, *_ in sorted(edits, reverse=True):
        text = text[:start] + rep + text[end:]
    return text, edits


def wants_black_text(rel: str) -> bool:
    return any(rel == p or (p.endswith("/") and rel.startswith(p))
               for p in BLACK_TEXT_PATHS)


def main():
    dry = "--dry-run" in sys.argv
    lib = Path("lib")
    if not lib.is_dir():
        sys.exit("مش لاقي فولدر lib — شغّل السكريبت من فولدر المشروع.")

    if not dry and not Path(BACKUP_DIR).exists():
        shutil.copytree(lib, BACKUP_DIR)
        print(f"تم أخذ نسخة احتياطية في {BACKUP_DIR}/")

    changed_files = size_changes = family_added = color_swaps = 0
    for path in sorted(lib.rglob("*.dart")):
        rel = path.relative_to(lib).as_posix()
        original = path.read_text(encoding="utf-8")
        updated, edits = process(original)

        if wants_black_text(rel) and "AppColors.textDark" in updated:
            color_swaps += updated.count("AppColors.textDark")
            updated = updated.replace("AppColors.textDark", "AppColors.textBlack")

        if updated == original:
            continue
        changed_files += 1
        size_changes += sum(1 for e in edits if e[3] != e[4])
        family_added += sum(1 for e in edits if "fontFamily" in e[2])
        if not dry:
            path.write_text(updated, encoding="utf-8")
        print(("[معاينة] " if dry else "[تم] ") + rel)

    print(
        f"\nالملفات المتأثرة: {changed_files} | أحجام اتغيرت: {size_changes} | "
        f"نصوص أساسية اتحط لها Tajawal: {family_added} | "
        f"ألوان نص اتحوّلت لأسود: {color_swaps}"
    )
    if dry:
        print("ده كان معاينة بس. شغّله من غير --dry-run للتطبيق.")


if __name__ == "__main__":
    main()