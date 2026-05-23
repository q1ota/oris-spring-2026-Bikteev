# TechStore

Простой интернет-магазин компьютерной техники на Spring Boot. Сделан по образцу DNS/МВидео.

**Стек:** Spring MVC · Spring Data JPA · Freemarker · H2 · Bootstrap 5

---

## Запуск

```bash
./gradlew bootRun
```

Открыть `http://localhost:8080`

H2 консоль: `http://localhost:8080/h2-console` (url: `jdbc:h2:mem:techstore`, user: `sa`, пароль пустой)

---

## Страницы

- `/` — главная
- `/catalog` — все категории
- `/catalog/{slug}` — товары с фильтром и сортировкой
- `/product/{id}` — карточка товара

Фильтрация: `?brand=Apple&minPrice=50000&maxPrice=150000&sort=price_asc`  
Язык: `?lang=ru` или `?lang=en` (сохраняется в cookie)

---

## REST API

Все запросы к `/api/**` требуют заголовок:
```
X-Hard-Security: my-secret-key-2024
```
Без него — 403. Секрет меняется в `application.yaml`.

### Категории

```
GET    /api/categories
GET    /api/categories/{id}
POST   /api/categories
PUT    /api/categories/{id}
DELETE /api/categories/{id}
```

Тело для POST/PUT:
```json
{ "name": "Телевизоры", "slug": "televizory", "description": "...", "imageUrl": "..." }
```

### Товары

```
GET    /api/products
GET    /api/products/{id}
POST   /api/products
PUT    /api/products/{id}
DELETE /api/products/{id}
PATCH  /api/products/{id}/price
```

Тело для POST/PUT:
```json
{ "name": "...", "price": 49990, "brand": "Samsung", "categoryId": 1, "available": true }
```

Тело для PATCH price:
```json
{ "price": 44990 }
```

### Характеристики

```
GET    /api/products/{id}/specs
POST   /api/products/{id}/specs
PUT    /api/products/{id}/specs/{specId}
DELETE /api/products/{id}/specs/{specId}
```

Тело:
```json
{ "specKey": "Процессор", "specValue": "Apple M3 Pro" }
```

---

## Схема БД

```
categories        products              product_specs
─────────────     ─────────────────     ──────────────
id   (PK)         id          (PK)      id         (PK)
name              name                  spec_key
slug (UNIQUE)     description           spec_value
description       price                 product_id (FK)
image_url         brand
                  image_url
                  available
                  category_id (FK)
```

Скрипты: `src/main/resources/db/schema.sql` и `data.sql`  
В data.sql 6 категорий, 20 товаров, характеристики для нескольких позиций

---

## Docker

Будет добавлен попозже с образом: `f-dns-site`

(редмишку и фронт сгенерил)