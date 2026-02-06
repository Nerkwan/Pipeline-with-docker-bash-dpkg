import re
import subprocess
#from pathlib import Path

#запуск команды покрытия с помощью модуля subprocess
result = subprocess.check_output(["lcov", "--summary", "artifacts/coverage/coverage.info"], text=True)

#поиск строки со значением functions с помощью регулярного выражения
match = re.search(r"functions\.*:\s+(\d+(?:\.\d+)?)%", result)

#если значение не найдено, то вывод ошибки
if not match:
    raise RuntimeError("Coverage percentage not found")

#извлечение значения покрытия из первого совпадения и преобразование в float
current = float(match.group(1))
#для передачи значения покрытия в build.sh
print(current)