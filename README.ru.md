<p align="center"><img src="assets/banner.svg" alt="Наби — нейросети просто" width="100%"></p>

<p align="center">
  <a href="https://neuralaibaby.tech/download.html"><img alt="Naby" src="https://img.shields.io/badge/Naby-download-11524e"></a>
  <img alt="Windows · macOS · Linux" src="https://img.shields.io/badge/Windows%20·%20macOS%20·%20Linux-есть-2bb3a3">
  <a href="professions"><img alt="140 профессий" src="https://img.shields.io/badge/профессий-140-e8a33d"></a>
  <a href="https://boosty.to/neuroaibaby/donate"><img alt="Поддержать на Boosty" src="https://img.shields.io/badge/❤%20поддержать-Boosty-f15f2c"></a>
  <a href="LICENSE.md"><img alt="Лицензия" src="https://img.shields.io/badge/лицензия-Наби%20%2B%20NPL--1.0-555"></a>
</p>

<p align="center"><a href="README.md">English</a> · <b>Русский</b> · <a href="README.zh.md">中文</a></p>

---

## Наби — настольный харнес для ИИ-агентов

Выберите модель для каждой роли, разрешите нужные инструменты и проверьте готовый файл. Для работы на своём компьютере выберите локальную модель и включите режим «Только внутри».

### Проверьте одну задачу

1. Сохраните [страницу проверки](https://raw.githubusercontent.com/AlexPechkin/Naby-AI-assistant/main/docs/demo/index.html) как index.html и откройте её в браузере.
2. Скачайте пример source.txt и передайте его Наби. Попросите прочитать пример и сохранить только число после Total в новый файл total.txt.
3. Выберите полученный файл на странице проверки. Повторите задачу с другими числами в новой папке.

Страница проверяет имя и содержимое файла локально. Она не устанавливает Наби и не определяет, какая модель выполнила задачу. Программа и пакеты профессий имеют разные [условия использования](LICENSE.md).

[Сборка 104](https://github.com/AlexPechkin/Naby-AI-assistant/releases/tag/v2026.12.13.3) · [Подключение Наби к Neovim через ACP и пример задания Harbor](docs/evaluation/). Введите /acp или /harbor в чате.

## Скачать

| | Установщик | |
|---|---|---|
| 🪟 **Windows 10 / 11** | [**Naby_Setup.exe**](https://neuralaibaby.tech/naby/dl.php?f=win) | Запустите и нажмите «Далее» — Python и всё нужное уже внутри |
| 🍎 **macOS 11+** | [**Naby_mac.zip**](https://neuralaibaby.tech/naby/dl.php?f=mac) | Распакуйте и перетащите *Naby.app* в «Программы» |
| 🐧 **Linux** | [**Naby_Install_Linux.sh**](https://neuralaibaby.tech/naby/dl.php?f=linux) | `bash Naby_Install_Linux.sh` |

[Актуальные установщики](https://neuralaibaby.tech/download.html) · [Текущее обновление](https://neuralaibaby.tech/naby/update-v3.json) · [Архив GitHub](../../releases)

## Первые пять минут

1. **Установите и запустите** — Наби сразу спросит язык.
2. **Выберите профессию** (или пропустите) — Наби посмотрит ваш компьютер и предложит нейросети и программы.
3. **Просто пишите**, что нужно. Помогают команды: `помощь`, `тест скорости`, `что ты делал сегодня`, `помощники`.

## Профессии — открыты для всех

Сам Наби — работа автора, а **профессии открыты**: их можно улучшать, создавать новые, менять и распространять по [Лицензии профессий Наби 1.0](LICENSE.md#часть-б--лицензия-профессий-наби-10).

| Папка | Что внутри |
|---|---|
| [`professions/verified`](professions/verified) | ✅ **Готово и проверено** автором Наби — профиль и пакет расчётов с тестами (10) |
| [`professions/in-progress`](professions/in-progress) | 🛠 **Ещё не готово** — профиль есть, пакет не проверен (130). Дорабатывайте! |
| [`professions/_template`](professions/_template) | Шаблон пакета на общей основе `profbase` — новая профессия начинается отсюда |

- **Как устроены профессии и как они подключаются к Наби** → [docs/professions/HOW_IT_WORKS.md](docs/professions/HOW_IT_WORKS.md)
- **Как сделать свою и прислать** → [docs/professions/CONTRIBUTING.md](docs/professions/CONTRIBUTING.md)
- **Попробовать свою профессию сразу:** скажите Наби `установи профессию https://github.com/вы/ваш-репозиторий` — он проверит её и поставит как профессию сообщества.

Лучшие присланные профессии автор проверяет и выпускает в следующей сборке Наби.

## Лицензия

- **Наби (программа)** — бесплатно для себя, семьи и учёбы; для работы и бизнеса нужна [коммерческая лицензия](https://neuralaibaby.tech/commercial.html). Полный текст — [Лицензионное соглашение](https://neuralaibaby.tech/license.html).
- **Профессии** (`professions/`, `docs/`, `tools/`) — [Лицензия профессий Наби 1.0](LICENSE.md#часть-б--лицензия-профессий-наби-10): меняйте, создавайте и распространяйте свободно, сохраняя указание авторства.

## Ссылки

📖 [Вики](../../wiki/Home-RU) · 🌐 [Сайт](https://neuralaibaby.tech) · 💼 [Коммерческая лицензия](https://neuralaibaby.tech/commercial.html) · ❤️ [Поддержать проект](https://boosty.to/neuroaibaby/donate) · 📜 [Патенты](https://neuralaibaby.tech/patents.html) · ✉️ innovate21@mail.ru

<p align="center"><sub>© 2026 Печкин Алексей Владиславович · Наби (Naby) — от NeyroAIBaby</sub></p>
