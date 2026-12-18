#!/bin/bash
# Получаем путь к папке, где лежит этот скрипт
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Указываем, что наша Java находится в подпапке java
JAVA_HOME="$DIR/java"

# Проверяем, есть ли Java
if [ -f "$JAVA_HOME/bin/java" ]; then
    echo "Запуск с портативной Java: $JAVA_HOME"
else
    echo "Ошибка: Java не найдена в папке $JAVA_HOME"
    echo "Попробую найти Java в системе (если установлена)..."
    # Если портативной Java нет, используем системную (если есть)
    JAVA_HOME=""
fi

# Создаем папку для игровых файлов, если её нет
mkdir -p "$DIR/minecraft"

# Запускаем TLauncher
# -Duser.home=$DIR/minecraft - заставляет игру думать, что домашняя папка пользователя находится в нашей папке minecraft
# Таким образом, все настройки и версии сохранятся в папку minecraft, а не в /home/user/
if [ -z "$JAVA_HOME" ]; then
    # Если нет портативной Java, пробуем системную
    java -Duser.home="$DIR/minecraft" -jar "$DIR/TLauncher.jar"
else
    # Запускаем нашей портативной Java
    "$JAVA_HOME/bin/java" -Duser.home="$DIR/minecraft" -jar "$DIR/TLauncher.jar"
fi