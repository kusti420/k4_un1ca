#!/usr/bin/env python3
"""The Slim recents pin tip names the switch and its page exactly as Settings shows them.

NAMES is copied from the SecSettings resources of the base firmware: screen_pinning_title and
other_security_settings (the page that holds the switch, under Security and privacy). es is es-rES.
"""
import re
import xml.etree.ElementTree as ET
from pathlib import Path

import keys

NAMES = {
    'en': ('Allow apps to be pinned to screen',
           'More security settings'),
    'ar': ('السماح بتثبيت التطبيقات على الشاشة',
           'مزيد من ضبط الحماية'),
    'az-rAZ': ('Proqramların ekrana bərkidilməsinə icazə ver',
               'Daha çox təhlükəs. parametri'),
    'b+sr+Latn': ('Dozvolite aplikacijama da budu zakačene na ekran',
                  'Još podešavanja zaštite'),
    'be-rBY': ('Дазволіць замацоўванне праграм на экране',
               'Іншыя налады бяспекі'),
    'bg': ('Разрешаване на закачване на приложения на екрана',
           'Още настройки за защита'),
    'bs': ('Dozvolite da aplikacije budu zakačene na ekran',
           'Više sigurnosnih postavki'),
    'cs': ('Povolit připnutí aplikací k obrazovce',
           'Další nastavení zabezpečení'),
    'da': ('Tillad fastgørelse af apps til skærm',
           'Flere sikkerhedsindstillinger'),
    'de': ('Anheften von Apps an den Bildschirm zulassen',
           'Weitere Sicherheitseinstellungen'),
    'el': ('Να επιτρέπεται το καρφίτσωμα εφαρμογών στην οθόνη',
           'Περισσότερες ρυθμίσ. ασφαλείας'),
    'es': ('Permitir anclar aplicaciones a la pantalla',
           'Más ajustes de seguridad'),
    'et-rEE': ('Luba rakenduste ekraanile kinnitamine',
               'Rohkem turvalisuse seadeid'),
    'fa': ('اجازه دادن به برنامه\u200cها برای پین شدن در صفحه',
           'تنظیمات امنیتی بیشتر'),
    'fi': ('Salli, että sovellukset kiinnitetään näyttöön',
           'Lisää suojausasetuksia'),
    'fr': ("Autorisez l'épinglage des applications à l'écran",
           'Autres paramètres de sécurité'),
    'hi': ('एप्स को स्क्रीन पर पिन करने की अनुमति दें',
           'सुरक्षा संबंधी और सेटिंग्स'),
    'hu': ('Alkalmazások képernyőre rögzítésének engedélyezése',
           'További biztonsági beállítások'),
    'in': ('Izinkan aplikasi untuk disematkan ke layar',
           'Pengaturan keamanan lainnya'),
    'it': ('Consenti aggiunta di applicazioni alla schermata',
           'Altre impostazioni di sicurezza'),
    'ja': ('画面へのアプリの固定を許可',
           'その他のセキュリティ設定'),
    'mk-rMK': ('Овозможете апликации да се прикачуваат на екранот',
               'Повеќе безбедносни поставувања'),
    'mr-rIN': ('ऍप्सना स्क्रीन वर पिन करण्याची अनुमती द्या',
               'अधिक सुरक्षा सेटिंग्स'),
    'nb': ('Tillat at apper festes på skjermen',
           'Flere sikkerhetsinnstillinger'),
    'nl': ('Toestaan dat apps worden vastgemaakt aan het scherm',
           'Meer beveiligingsinstellingen'),
    'pl': ('Zezwól na przypinanie aplikacji do ekranu',
           'Więcej ustawień bezpieczeństwa'),
    'pt-rBR': ('Permitir que os aplicativos sejam fixados à tela',
               'Mais configurações de segurança'),
    'pt-rPT': ('Permitir que as aplicações sejam afixadas no ecrã',
               'Mais definições de segurança'),
    'ro': ('Permiteți fixarea aplicațiilor pe ecran',
           'Mai multe setări de securitate'),
    'ru': ('Разрешить закрепление приложений на экране',
           'Другие настройки безопасности'),
    'sq-rAL': ('Lejo app-et që të nguliten në ekran',
               'Cilësime të tjera të sigurisë'),
    'sr': ('Дозволите апликацијама да буду закачене на екран',
           'Још подешавања заштите'),
    'sv': ('Tillåt att appar får fästas på skärmen',
           'Fler säkerhetsinställningar'),
    'th': ('อนุญาตให้ปักหมุดแอปบนหน้าจอได้',
           'การตั้งค่าความปลอดภัยเพิ่มเติม'),
    'tr': ('Uygulamaların ekrana sabitlenmesine izin ver',
           'Daha fazla güvenlik ayarı'),
    'uk': ('Дозволити закріплювати програми на екрані',
           'Додаткові налаштування безпеки'),
    'uz-rUZ': ('Ilovalarning ekranga qadalishiga ruxsat',
               'Ko‘proq xavfsizlik sozlamalari'),
    'vi': ('Cho phép ghim ứng dụng lên màn hình',
           'Cài đặt bảo mật khác'),
    'zh-rCN': ('允许应用程序固定至屏幕',
               '更多安全设置'),
    'zh-rHK': ('允許應用程式釘選至螢幕',
               '更多安全性設定'),
    'zh-rTW': ('允許將應用程式釘選到螢幕',
               '更多安全性設定'),
    'ko': ('화면에 앱 고정 허용',
           '기타 보안 설정'),
    'hr': ('Dopusti aplikacijama da se prikvače na zaslon',
           'Više sigurnosnih postavki'),
    'sk': ('Povoliť pripínanie aplikácií na obrazovku',
           'Ďalšie nastavenia zabezpečenia'),
    'sl': ('Omogoči pripenjanje aplikacij na zaslon',
           'Več varnostnih nastavitev'),
    'lt': ('Leisti prisegti programas ekrane',
           'Daugiau saugumo nustatymų'),
    'lv': ('Atļaujiet programmu piespraušanu ekrānā',
           'Citi drošības iestatījumi'),
}
KEY = 'sec_ext_slim_recents_tips_pin_summary'

repo = Path(__file__).resolve().parents[5]
texts = {'en': keys.collect(repo)[0][KEY]}
for path in (repo / keys.ME / 'res').glob('values-*/*.xml'):
    for node in ET.parse(path).getroot().findall('string'):
        if node.get('name') == KEY:
            texts[path.parent.name[7:]] = ''.join(node.itertext())
assert set(texts) == set(NAMES), ('languages without a text or a name', sorted(set(texts) ^ set(NAMES)))
bad = ['%s: does not say %r' % (lang, name) for lang in sorted(texts) for name in NAMES[lang]
       if name not in re.sub(r'\\(.)', r'\1', texts[lang])]
assert not bad, '\n'.join(bad)
print('pin tip: Samsung\'s names in %d languages' % len(texts))
