"""אימות ארכיון, ארכיטקטורות ויישור ELF. חתימה ויישור ZIP נבדקים בנפרד בכלי Android."""
import argparse
import hashlib
import json
from pathlib import Path
import struct
import zipfile

parser = argparse.ArgumentParser()
parser.add_argument('apk', type=Path)
args = parser.parse_args()
report = {'file': args.apk.name, 'sha256': hashlib.file_digest(args.apk.open('rb'), 'sha256').hexdigest(), 'size_bytes': args.apk.stat().st_size}
with zipfile.ZipFile(args.apk) as apk:
    assert apk.testzip() is None, 'APK ZIP checksum failure'
    names = set(apk.namelist())
    assert {'AndroidManifest.xml', 'classes.dex'}.issubset(names)
    assert not any(n.endswith(('.jks', '.keystore', 'key.properties')) for n in names)
    libraries = sorted(n for n in names if n.startswith('lib/') and n.endswith('.so'))
    assert {n.split('/')[1] for n in libraries} == {'arm64-v8a', 'x86_64'}
    assert all(f'lib/{abi}/{library}' in names for abi in ('arm64-v8a', 'x86_64') for library in ('libapp.so', 'libflutter.so'))
    report['native_libraries'] = {}
    for name in libraries:
        data = apk.read(name)
        assert data[:6] == b'\x7fELF\x02\x01', name
        machine = struct.unpack_from('<H', data, 18)[0]
        assert machine == (183 if '/arm64-v8a/' in name else 62), name
        phoff = struct.unpack_from('<Q', data, 32)[0]
        phsize, phcount = struct.unpack_from('<HH', data, 54)
        alignments = []
        for index in range(phcount):
            ptype, flags, offset, vaddr, paddr, filesz, memsz, alignment = struct.unpack_from('<IIQQQQQQ', data, phoff + index * phsize)
            if ptype == 1:
                assert alignment >= 16384 and offset % 16384 == vaddr % 16384, (name, alignment)
                alignments.append(alignment)
        assert alignments
        report['native_libraries'][name] = {'elf_machine': machine, 'load_segment_alignment': alignments, 'compatible_with_16k_alignment': True}
report['result'] = 'PASS'
print(json.dumps(report, indent=2))
