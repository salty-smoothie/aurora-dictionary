TARGET = moe.smoothie.dictionary
TEMPLATE = app

CONFIG += auroraapp

LIBS += -lz -lquazip -L../quazip/quazip

QT += sql core

DEPENDPATH += . ../quazip/quazip
INCLUDEPATH += . ../quazip/quazip
QMAKE_LFLAGS += -Wl,-rpath,\\$${LITERAL_DOLLAR}$${LITERAL_DOLLAR}ORIGIN/../share/moe.smoothie.dictionary/lib

SOURCES += \
    src/moe.smoothie.dictionary.cpp \
    src/databasemanager.cpp \
    src/heinzelnisseelement.cpp \
    src/heinzelnissemodel.cpp \
    src/dictccimportermodel.cpp \
    src/dictccimportworker.cpp \
    src/dictionarymodel.cpp \
    src/dictionarymetadata.cpp \
    src/dictccword.cpp \
    src/dictionarysearchworker.cpp \
    src/curiosity.cpp \
    src/cloudapi.cpp

HEADERS += \
    src/heinzelnisseelement.h \
    src/databasemanager.h \
    src/heinzelnissemodel.h \
    src/dictccimportermodel.h \
    src/dictccimportworker.h \
    src/dictionarymodel.h \
    src/dictionarymetadata.h \
    src/dictccword.h \
    src/dictionarysearchworker.h \
    src/curiosity.h \
    src/cloudapi.h

# Note: version number can be configured in the yaml-file
DEFINES += APP_VERSION=\\\"$$VERSION\\\"
DEFINES += APP_RELEASE=\\\"$$RELEASE\\\"

OLD_DEFINES = "$$cat($$OUT_PWD/requires_defines.h)"
!equals(OLD_DEFINES, $$join(DEFINES, ";", "//")) {
    NEW_DEFINES = "$$join(DEFINES, ";", "//")"
    write_file("$$OUT_PWD/requires_defines.h", NEW_DEFINES)
    message("DEFINES changed...")
}

AURORAAPP_ICONS = 86x86 108x108 128x128 172x172 256x256

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/moe.smoothie.dictionary.ts \
    translations/moe.smoothie.dictionary-ru.ts

DISTFILES += \
    qml/components/*.qml \
    qml/pages/*.qml \
    qml/sf-docked-tab-bar/*.qml \
    moe.smoothie.dictionary.qml \
    translations/moe.smoothie.dictionary.ts \
    translations/moe.smoothie.dictionary-ru.ts \
    application.pro
