#!/bin/bash
# Перекодирует рекурсивно в текущем каталоге имена
# файлов и директорий в транслит.

# shopt встроенная команда оболочки. Управляет опциями оболочки
# Если в директории нет ни одного файла, соответствующего шаблону,
# то за имя файла принимается сам шаблон.
# Ключ nullglob исправляет эту ситуацию
shopt -s nullglob
NAME=$1
# sed-ом заменяем символы кирилицы на символы латиницы
TRS=`echo $NAME | sed "y/абвгдезийклмнопрстуфхцы/abvgdezijklmnoprstufhcy/"`
TRS=`echo $TRS | sed "y/АБВГДЕЗИЙКЛМНОПРСТУФХЦЫ/ABVGDEZIJKLMNOPRSTUFHCY/"`
TRS=${TRS//ч/ch}; TRS=${TRS//Ч/Ch}
TRS=${TRS//ш/sh}; TRS=${TRS//Ш/Sh}
TRS=${TRS//ё/jo}; TRS=${TRS//Ё/Jo} 
TRS=${TRS//ж/zh}; TRS=${TRS//Ж/Zh}
#TRS=${TRS//щ/sh\’}; TRS=${TRS//Щ/Sh\’} 
TRS=${TRS//щ/sh}; TRS=${TRS//Щ/Sh} 
TRS=${TRS//э/je}; TRS=${TRS//Э/Je}
TRS=${TRS//ю/ju}; TRS=${TRS//Ю/Ju}
TRS=${TRS//я/ja}; TRS=${TRS//Я/Ja}
#TRS=${TRS//ъ/\`}; TRS=${TRS//Ъ/\`} 
#TRS=${TRS//ь/\’}; TRS=${TRS//Ь/\’}
TRS=${TRS//ъ/}; TRS=${TRS//Ъ/} 
TRS=${TRS//ь/}; TRS=${TRS//Ь/}
TRS=${TRS// /-}

echo $TRS
