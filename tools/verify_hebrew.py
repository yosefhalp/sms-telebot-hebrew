"""בדיקות לוקליזציה ללא רשת, חשבונות, הרשאות או שליחת הודעות."""
import json
import hashlib
import pathlib
import re
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).resolve().parents[1]
BASE = '18c151445d16fbdc75369cd05e5639c42003bbc5'
baseline = json.loads((ROOT / 'tools/upstream_localization_baseline.json').read_text(encoding='utf-8'))
assert baseline['upstream_commit'] == BASE
en = json.loads((ROOT / 'lib/l10n/app_en.arb').read_text(encoding='utf-8'))
he = json.loads((ROOT / 'lib/l10n/app_he.arb').read_text(encoding='utf-8'))
keys = {k for k in en if not k.startswith('@')}
assert keys == set(baseline['arb_keys']) | {'error_unknownProvider'}
assert keys == {k for k in he if not k.startswith('@')}, 'Missing or additional ARB keys'
for key in sorted(keys):
    text = he[key]
    assert isinstance(text, str) and text.strip(), key
    assert re.findall(r'\{\w+\}', en[key]) == re.findall(r'\{\w+\}', text), key
    assert '\ufffd' not in text, key
    assert re.search(r'[\u0590-\u05ff]', text), key
    assert text.count('\u2066') == text.count('\u2069'), key
    if '@' + key in en:
        assert he['@' + key] == en['@' + key], key
assert '/^\\d*555$/' in he['help_filters_03'], 'Regex example changed'
assert he['consent_details'].endswith(' '), 'Link separator missing'

native_path = pathlib.Path('android/app/src/main/res/values/strings.xml')
native = {s.attrib['name']: s.text for s in ET.parse(ROOT / native_path).getroot()}
native_he = {s.attrib['name']: s.text for s in ET.parse(ROOT / 'android/app/src/main/res/values-he/strings.xml').getroot()}
assert native == native_he, 'Native Hebrew and fallback resources differ'
assert set(native) == set(baseline['native_resource_keys']) | {'app_name', 'background_channel', 'worker_channel'}
assert all(text and '\ufffd' not in text for text in native.values())
assert all(re.search(r'[\u0590-\u05ff]', text) for key, text in native.items() if key != 'sms')

manifest_path = 'android/app/src/main/AndroidManifest.xml'
new_manifest = ET.parse(ROOT / manifest_path).getroot()
android = '{http://schemas.android.com/apk/res/android}'
permissions = lambda m: sorted(e.attrib[android + 'name'] for e in m.findall('uses-permission'))
assert baseline['permissions'] == permissions(new_manifest), 'Permissions changed'
new_app = new_manifest.find('application')
assert new_app.attrib[android + 'supportsRtl'] == 'true'
components = lambda app: [ET.tostring(e) for e in app if e.tag in {'service', 'receiver', 'provider', 'activity'}]
assert baseline['components_sha256'] == hashlib.sha256(b''.join(components(new_app))).hexdigest(), 'Android components changed'

# קוד לוגיקה נשאר זהה; בשני קובצי השירות הוחלף רק שם ערוץ התראות במשאב מתורגם.
native_dir = ROOT / 'android/app/src/main/kotlin/com/teslor/sms_telebot'
assert {p.relative_to(ROOT).as_posix() for p in native_dir.glob('*.kt')} == set(baseline['native_expected_sha256'])
for file in native_dir.glob('*.kt'):
    relative = file.relative_to(ROOT).as_posix()
    digest = hashlib.sha256('\n'.join(file.read_text(encoding='utf-8').splitlines()).encode('utf-8')).hexdigest()
    assert baseline['native_expected_sha256'][relative] == digest, relative

main = (ROOT / 'lib/main.dart').read_text(encoding='utf-8')
assert "locale: const Locale('he')" in main
assert "supportedLocales: const [Locale('he')]" in main
assert 'com.teslor.sms_telebot.hebrew' in (ROOT / 'android/app/build.gradle.kts').read_text(encoding='utf-8')
print(json.dumps({
    'result': 'PASS', 'arb_strings': len(keys), 'native_strings': len(native),
    'placeholders': 'unchanged', 'bidi_isolates': 'balanced',
    'permissions': 'unchanged', 'android_components': 'unchanged',
    'native_logic': 'unchanged; notification channel labels localized',
    'network_or_messages_used': False,
}, indent=2))
