"""ייצוג גלוי של תווי כיווניות בקוד שנוצר, בלי לשנות את הטקסט שמוצג למשתמש."""
from pathlib import Path

root = Path(__file__).resolve().parents[1]
arb = root / 'lib/l10n/app_he.arb'
text = arb.read_text(encoding='utf-8')
for codepoint in (0x2066, 0x2069):
    text = text.replace(chr(codepoint), f'\\u{codepoint:04x}')
arb.write_text(text, encoding='utf-8', newline='\n')
generated = root / 'lib/l10n/generated/app_localizations_he.dart'
if generated.exists():
    text = generated.read_text(encoding='utf-8')
    for codepoint in (0x2066, 0x2069):
        text = text.replace(chr(codepoint), f'\\u{codepoint:04x}')
    generated.write_text(text, encoding='utf-8', newline='\n')
