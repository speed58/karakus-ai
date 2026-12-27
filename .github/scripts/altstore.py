#!/usr/bin/env python3
# AltStore kaynağı (altstore.json) üretir. Developer: KARAKUS · İ.K.S.X
# Kullanım: altstore.py Info.plist Karakus.ipa SURUM YAPI "notlar"
import datetime, json, os, plistlib, sys

info, ipa, surum, yapi, notlar = sys.argv[1:6]
p = plistlib.load(open(info, 'rb'))
repo = os.environ.get('GITHUB_REPOSITORY', 'speed58/karakus-ai')
site = f'https://github.com/{repo}'
ikon = f'https://raw.githubusercontent.com/{repo}/main/Karakus/Assets.xcassets/AppIcon.appiconset/icon-1024.png'
# AltStore, kaynaktaki izinlerin uygulamadakilerle aynı olmasını ister: doğrudan derlenen uygulamadan alınır
gizlilik = {k: v for k, v in p.items() if k.startswith('NS') and k.endswith('UsageDescription')}

kaynak = {
    'name': 'Karakuş',
    'identifier': 'com.karakus.kaynak',
    'subtitle': 'Karakuş sesli asistanın iPhone uygulaması',
    'description': 'Karakuş, sesli kişisel asistan. Developer: KARAKUS · İ.K.S.X',
    'iconURL': ikon,
    'website': site,
    'tintColor': '0B1252',
    'apps': [{
        'name': 'Karakuş',
        'bundleIdentifier': p['CFBundleIdentifier'],
        'developerName': 'KARAKUS · İ.K.S.X',
        'subtitle': 'Sesli kişisel asistan',
        'localizedDescription': 'Sesli komutla arama, mesaj, alarm, ajanda, web araması, kamera ile karekod ve fiyat. Uygulama sunucundaki Karakuş\'u açar.',
        'iconURL': ikon,
        'tintColor': '0B1252',
        'category': 'utilities',
        'screenshots': [],
        'versions': [{
            'version': p.get('CFBundleShortVersionString', surum),
            'buildVersion': p.get('CFBundleVersion', yapi),
            'date': datetime.date.today().isoformat(),
            'localizedDescription': notlar,
            'downloadURL': f'{site}/releases/download/v{surum}/Karakus.ipa',
            'size': os.path.getsize(ipa),
            'minOSVersion': p.get('MinimumOSVersion', '15.0'),
        }],
        'appPermissions': {'entitlements': [], 'privacy': gizlilik},
    }],
    'news': [],
}
print(json.dumps(kaynak, ensure_ascii=False, indent=2))
