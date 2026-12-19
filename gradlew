#!/bin/sh

APP_HOME=$( cd -P "$( dirname "$0" )" >/dev/null 2>&1 && pwd ) || exit
CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar

if [ -n "$JAVA_HOME" ] ; then
    if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
        JAVACMD=$JAVA_HOME/jre/sh/java
    else
        JAVACMD=$JAVA_HOME/bin/java
    fi
else
    JAVACMD=$(command -v java)
fi

if [ -z "$JAVACMD" ] ; then
    echo "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH." >&2
    exit 1
fi

# Pastikan gradle-wrapper.jar versi 8.9 ada agar tidak memakai Gradle 6.1.1 bawaan sistem
if [ ! -f "$CLASSPATH" ] ; then
    echo "Mengunduh gradle-wrapper.jar (Gradle 8.9)..."
    mkdir -p "$APP_HOME/gradle/wrapper"
    URL="https://raw.githubusercontent.com/gradle/gradle/v8.9.0/gradle/wrapper/gradle-wrapper.jar"
    if command -v curl >/dev/null 2>&1 ; then
        curl -fsSL -o "$CLASSPATH" "$URL"
    elif command -v wget >/dev/null 2>&1 ; then
        wget -qO "$CLASSPATH" "$URL"
    fi
fi

if [ ! -s "$CLASSPATH" ] ; then
    rm -f "$CLASSPATH"
    echo "ERROR: Gagal mengunduh gradle-wrapper.jar." >&2
    echo "Pastikan koneksi internet aktif, lalu jalankan ulang build." >&2
    exit 1
fi

exec "$JAVACMD" -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
