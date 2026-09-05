TEMPLATE = subdirs

quazip_lib.file = quazip/quazip/dictionary-quazip.pro
quazip_lib.target = quazip-lib

app_src.subdir = src
app_src.target = app-src
app_src.depends = quazip-lib

SUBDIRS = quazip_lib app_src

OTHER_FILES += \
    rpm/moe.smoothie.dictionary.spec \
    translations/*.ts \
    moe.smoothie.dictionary.desktop \
    qml/components/*.qml \
    qml/sf-docked-tab-bar/*.qml \
    qml/pages/*.qml \
    qml/*.qml \
    db/heinzelliste.db

# to disable building translations every time, comment out the
# following CONFIG line
CONFIG += auroraapp_i18n

# German translation is enabled as an example. If you aren't
# planning to localize your app, remember to comment out the
# following TRANSLATIONS line. And also do not forget to
# modify the localized app name in the the .desktop file.
TRANSLATIONS += \
    translations/moe.smoothie.dictionary.ts \
    translations/moe.smoothie.dictionary-*.ts

app_name = moe.smoothie.dictionary

database.files = db
database.path = /usr/share/$${app_name}

images.files = images
images.path = /usr/share/$${app_name}

desktop.files = $${app_name}.desktop
desktop.path = /usr/share/applications

INSTALLS += db images desktop

icons = 86x86 108x108 128x128 172x172 256x256

for(resolution, icons) {
    icon_variant.files = icons/$${resolution}/$${app_name}.png
    icon_variant.path = /usr/share/icons/hicolor/$${resolution}/apps
    
    INSTALLS += icon_variant
}

DISTFILES += \
    images/*.png \
    qml/*.qml \
    pml/components/*.qml \
    qml/sf-docked-tab-bar/*.qml \
    pml/pages/*.qml \
    rpm/moe.smoothie.dictionary.changes \
    rpm/moe.smoothie.dictionary.spec \
    moe.smoothie.dictionary.desktop \
    translation/*.ts \
    LICENSE \
    README.md \
