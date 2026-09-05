TEMPLATE = subdirs

quazip_lib.file = quazip/quazip/dictionary-quazip.pro
quazip_lib.target = quazip-lib

app_src.subdir = application
app_src.target = app-src
app_src.depends = quazip-lib

SUBDIRS = quazip_lib app_src

OTHER_FILES += \
    rpm/moe.smoothie.dictionary.spec \
    db/heinzelliste.db

app_name = moe.smoothie.dictionary

database.files = db
database.path = /usr/share/$${app_name}

images.files = images
images.path = /usr/share/$${app_name}

INSTALLS += database images

DISTFILES += \
    images/*.png \
    rpm/moe.smoothie.dictionary.changes \
    rpm/moe.smoothie.dictionary.spec \
    LICENSE \
    README.md \
