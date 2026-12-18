# Digitron

Мобильный каталог техники Digitron (digitron.kz): список товаров, карточка товара, фильтр и избранное.

**Автор:** Ергазы (индивидуальный проект)

## API

Свой публичный API магазина, без ключей: `https://api.digitron.kz`

| Запрос | Что делает |
|---|---|
| `GET /products?page=1&pageSize=50` | список товаров |
| `&inStock=true` | только в наличии |
| `&sort=price-asc` / `price-desc` | сортировка по цене |
| `GET /products/:id` | товар с характеристиками, описанием и гарантией |

Сортировка «По названию» делается в приложении.

## Swift-пакеты

- **Kingfisher**: загрузка и кэш картинок товаров, не даёт показать чужую картинку в переиспользуемой ячейке.

`Package.resolved` лежит в репозитории.

## Экраны

| | | |
|---|---|---|
| Каталог<br>![](Screenshots/01-catalog.png) | Загрузка<br>![](Screenshots/02a-loading.png) | Ошибка<br>![](Screenshots/02b-error.png) |
| Деталь<br>![](Screenshots/03-detail.png) | Деталь без цены<br>![](Screenshots/04-detail-no-price.png) | Фильтр<br>![](Screenshots/05-filter.png) |
| Избранное пусто<br>![](Screenshots/06-favorites-empty.png) | Избранное<br>![](Screenshots/07-favorites.png) | Launch screen<br>![](Screenshots/09-launch.png) |

Иконка приложения: `Screenshots/08-app-icon.png`.

## Структура

```
Models/      Product (Codable), FilterOptions, ScreenState
Services/    API, ProductService (URLSession), FavoritesStore (UserDefaults)
Screens/     Каталог, Деталь, Фильтр, Избранное, ProductCell
Extensions/  подписи и цвета наличия
```

## Где что из требований

- **Данные вперёд:** каталог передаёт товар в деталь и текущие настройки в фильтр (`prepare(for:)`).
- **Данные назад:** `FilterViewControllerDelegate`, свой протокол.
- **Состояния:** `enum ScreenState` (загрузка, данные, пусто, ошибка с «Повторить»).
- **Замыкания:** `ProductService.fetchProducts(..., completion:)`.
- **Вёрстка:** только Storyboard, без констрейнтов в коде.
