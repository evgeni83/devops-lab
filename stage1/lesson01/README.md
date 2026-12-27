# Этап 1. Занятие 1 — файловая система и CLI

## Короткая теория

**В Linux всё — файл.** Даже устройства и процессы видны как файлы.

Ключевые каталоги:

| Путь | Что там |
|---|---|
| `/` | корень файловой системы |
| `/home/<user>` (`~`) | домашний каталог пользователя |
| `/etc` | конфигурация системы и сервисов |
| `/var/log` | логи |
| `/tmp` | временные файлы (очищается при перезагрузке) |
| `/usr/bin`, `/bin` | исполняемые программы |
| `/proc` | виртуальная ФС: процессы, CPU, память |

**Пути:** абсолютный начинается с `/` (`/etc/hosts`), относительный — от текущего каталога (`./file`, `../file`). `~` = домашний каталог, `.` = текущий, `..` = родительский.

**Потоки ввода-вывода** у каждой команды:
- stdin (0) — вход, stdout (1) — обычный вывод, stderr (2) — ошибки.
- `>` — перенаправить stdout в файл (перезаписать), `>>` — дописать в конец.
- `2>` — перенаправить stderr, `2>&1` — ошибки туда же, куда stdout.
- `|` (пайп) — stdout одной команды становится stdin следующей.

**Полезные команды:** `pwd`, `ls -la`, `cd`, `cat`, `less`, `head`, `tail -f`, `grep`, `wc`, `sort`, `uniq`, `cut`, `find`, `du`, `df`, `which`, `man`, `--help`.

## Задание 1.1

Все команды выполняй в `~/devops-lab/stage1/lesson01`.

1. Подготовь каталог и посмотри окружение:
   ```bash
   mkdir -p ~/devops-lab/stage1/lesson01
   cd ~/devops-lab/stage1/lesson01
   pwd
   whoami
   hostname
   echo $SHELL
   ls -la ~
   ```
2. Потренируй перенаправления:
   ```bash
   echo "первая строка" > file.txt
   echo "вторая строка" >> file.txt
   echo "третья строка" >> file.txt
   cat file.txt
   wc -l file.txt
   ```
3. Потренируй пайпы:
   ```bash
   cat file.txt | grep "вторая"
   sort -r file.txt
   head -5 /etc/passwd | cut -d: -f1
   ls /nonexistent 2> err.txt; cat err.txt
   ```
4. Поиск и размеры:
   ```bash
   find ~/devops-lab -name "*.md"
   du -sh ~/devops-lab
   df -h /
   which git
   type cd
   ```
5. Загляни в системные файлы:
   ```bash
   head -3 /etc/os-release
   tail -5 /var/log/syslog 2>/dev/null || echo "нет доступа/файла"
   ls /proc | head
   cat /proc/cpuinfo | grep "model name" | head -1
   ```

## Вопросы (ответь коротко)

1. Чем отличается `>` от `>>`?
2. Что делает `2>` и зачем это нужно?
3. Зачем нужен пайп `|`? Приведи свой пример.
4. Чем отличается `/etc` от `/var/log`? Приведи примеры файлов из каждого.
5. Что такое PID? (подсказка: посмотри `echo $$`)
6. Как узнать, где находится исполняемый файл команды `git`?

## После выполнения

Закоммить и запушь результат (потренируем Git):

```bash
cd ~/devops-lab
git add stage1/lesson01
git commit -m "feat(stage1): lesson01 filesystem and CLI"
git push
```
