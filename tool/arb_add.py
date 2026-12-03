"""Add keys to Dashboard ARB files: python3 addkeys.py key=ar|en ..."""
import json, sys, collections
import os
base = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Dashboard", "lib", "l10n") + "/"
ar = json.load(open(base + 'app_ar.arb'), object_pairs_hook=collections.OrderedDict)
en = json.load(open(base + 'app_en.arb'), object_pairs_hook=collections.OrderedDict)
for arg in sys.argv[1:]:
    k, v = arg.split('=', 1)
    a, e = v.split('|', 1)
    ar[k] = a; en[k] = e
    import re
    ph = re.findall(r'\{(\w+)\}', a)
    if ph: ar['@' + k] = {'placeholders': {p: {} for p in ph}}
json.dump(ar, open(base + 'app_ar.arb', 'w'), ensure_ascii=False, indent=2); open(base + 'app_ar.arb', 'a').write('\n')
json.dump(en, open(base + 'app_en.arb', 'w'), ensure_ascii=False, indent=2); open(base + 'app_en.arb', 'a').write('\n')
print('ok', len(sys.argv) - 1)
