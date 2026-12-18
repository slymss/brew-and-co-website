# Brew & Co.

A responsive, single-page coffee shop concept built with HTML, CSS and vanilla JavaScript. The page includes a café introduction, a food and drink menu, visit information and mobile navigation.

## Run locally

Open `index.html` in a browser. No installation or build step is required.

For a local HTTP server, run the following command from this folder if Python is installed.

```sh
python -m http.server 8000 --bind 127.0.0.1
```

Then open `http://127.0.0.1:8000`. Stop the server with Ctrl+C.

## Project files

- `index.html` contains the page content and navigation.
- `styles.css` contains the layout, typography and responsive styles.
- `script.js` controls mobile navigation and the footer year.
- `assets/` contains the local photographs.
- `upwork-preview.png` is a promotional cover.
- `UPWORK_DESCRIPTION.md` contains English portfolio copy.

## Checks

With Node.js installed, run `node --check script.js` and `node verify.js` to check JavaScript syntax, local references and anchor targets.

The optional Google Fonts stylesheet requires an internet connection. Georgia and Arial are used as fallbacks. The café, prices, location and hours are fictional sample content.

---

## О проекте

Brew & Co. — адаптивный одностраничный сайт кофейни на HTML, CSS и чистом JavaScript. На странице есть рассказ о кофейне, меню с ценами, информация о посещении и мобильная навигация.

## Локальный запуск

Откройте `index.html` в браузере. Установка зависимостей и сборка не нужны.

Для запуска через локальный сервер, если установлен Python, выполните в папке проекта

```sh
python -m http.server 8000 --bind 127.0.0.1
```

Откройте `http://127.0.0.1:8000`. Для остановки сервера нажмите Ctrl+C.

## Файлы проекта

- `index.html` содержит контент и навигацию.
- `styles.css` отвечает за вёрстку, типографику и адаптивность.
- `script.js` управляет мобильным меню и годом в подвале.
- `assets/` содержит фотографии.
- `upwork-preview.png` — обложка для портфолио.
- `UPWORK_DESCRIPTION.md` содержит английское описание для портфолио.

## Проверки

Если установлен Node.js, выполните `node --check script.js` и `node verify.js` для проверки синтаксиса JavaScript, локальных файлов и ссылок на разделы.

Для загрузки шрифтов Google Fonts нужен интернет. Без него используются Georgia и Arial. Кофейня, цены, адрес и часы работы вымышлены.
