-- Категории
INSERT INTO categories (id, name, slug, description, image_url) VALUES
(1, 'Ноутбуки',        'noutbuki',           'Ноутбуки для работы, учёбы и игр от ведущих мировых брендов',        'https://picsum.photos/seed/laptops/600/400'),
(2, 'Компьютеры',      'kompyutery',          'Готовые сборки и моноблоки для любых задач',                          'https://picsum.photos/seed/desktops/600/400'),
(3, 'Мониторы',        'monitory',            'IPS, VA и OLED мониторы с диагональю от 24 до 49 дюймов',            'https://picsum.photos/seed/monitors/600/400'),
(4, 'Комплектующие',   'komplektuyushchie',   'Процессоры, видеокарты, оперативная память и накопители',            'https://picsum.photos/seed/components/600/400'),
(5, 'Периферия',       'periferiya',          'Клавиатуры, мыши, наушники и другие аксессуары',                     'https://picsum.photos/seed/peripherals/600/400'),
(6, 'Смартфоны',       'smartfony',           'Флагманы и бюджетные смартфоны на Android и iOS',                    'https://picsum.photos/seed/phones/600/400');

-- Ноутбуки
INSERT INTO products (id, name, description, price, brand, image_url, available, category_id) VALUES
(1,  'Apple MacBook Pro 14" M3 Pro',    'Профессиональный ноутбук на чипе Apple M3 Pro с дисплеем Liquid Retina XDR. Создан для работы с видео, 3D и сложными вычислениями.',  149990.00, 'Apple',  'https://picsum.photos/seed/macbook14/500/400', true,  1),
(2,  'Lenovo ThinkPad X1 Carbon Gen 12','Легендарная бизнес-серия. Матовый IPS-дисплей, клавиатура с подсветкой, и поддержка LTE 5G в корпусе толщиной 14.9 мм.',             89990.00,  'Lenovo', 'https://picsum.photos/seed/thinkpad/500/400',  true,  1),
(3,  'ASUS ROG Zephyrus G14 2024',      'Игровой ноутбук с AMD Ryzen 9 8945HS и NVIDIA RTX 4070. Экран OLED 144 Гц, RGB-подсветка AniMe Matrix.',                             109990.00, 'ASUS',   'https://picsum.photos/seed/rogzep/500/400',    true,  1),
(4,  'HP Pavilion 15-eg3',              'Универсальный ноутбук для повседневных задач. Intel Core i5-1335U, 16 ГБ DDR5, SSD 512 ГБ, IPS-экран Full HD.',                      54990.00,  'HP',     'https://picsum.photos/seed/hppav/500/400',     true,  1),
(5,  'Acer Swift Go 14 OLED',           'Тонкий и лёгкий ноутбук с OLED-дисплеем 2.8K 90 Гц. Intel Core Ultra 5 125H, автономность до 12 часов.',                            69990.00,  'Acer',   'https://picsum.photos/seed/acerswift/500/400', true,  1);

-- Компьютеры
INSERT INTO products (id, name, description, price, brand, image_url, available, category_id) VALUES
(6,  'TechStore Gaming Pro',            'Игровой компьютер нашей сборки: Intel Core i7-14700K, 32 ГБ DDR5, RTX 4070 Ti, SSD 1 ТБ NVMe.',                                    129990.00, 'TechStore', 'https://picsum.photos/seed/gaming-pc/500/400',  true,  2),
(7,  'TechStore Office Basic',          'Надёжный офисный компьютер: Intel Core i5-12400, 16 ГБ DDR4, SSD 480 ГБ. Тихий и экономичный.',                                    34990.00,  'TechStore', 'https://picsum.photos/seed/office-pc/500/400',  true,  2),
(8,  'MSI Trident X Plus',              'Компактный игровой ПК в стильном корпусе. Core i9-14900F, RTX 4080, 64 ГБ DDR5.',                                                   199990.00, 'MSI',       'https://picsum.photos/seed/msitrident/500/400', false, 2);

-- Мониторы
INSERT INTO products (id, name, description, price, brand, image_url, available, category_id) VALUES
(9,  'Samsung Odyssey G5 27"',          'Изогнутый игровой монитор 1000R. Разрешение 2560×1440, частота 165 Гц, время отклика 1 мс.',                                        24990.00,  'Samsung', 'https://picsum.photos/seed/samsung27/500/400',  true,  3),
(10, 'LG UltraWide 34WP85C',            'Широкоформатный монитор 34" 21:9 с IPS-матрицей. Разрешение 3440×1440, USB-C 96W, встроенный KVM.',                                 44990.00,  'LG',      'https://picsum.photos/seed/lgultra/500/400',    true,  3),
(11, 'ASUS ProArt PA32UCX-PK 32"',      'Профессиональный 4K монитор для дизайнеров. Thunderbolt 4, 100% DCI-P3, аппаратная калибровка.',                                     89990.00,  'ASUS',    'https://picsum.photos/seed/asusproart/500/400', true,  3);

-- Комплектующие
INSERT INTO products (id, name, description, price, brand, image_url, available, category_id) VALUES
(12, 'NVIDIA GeForce RTX 4070 12GB',    'Высокопроизводительная видеокарта для игр в 4K. DLSS 3, трассировка лучей, 12 ГБ GDDR6X.',                                          59990.00,  'NVIDIA',   'https://picsum.photos/seed/rtx4070/500/400',   true,  4),
(13, 'AMD Ryzen 9 7900X',               'Флагманский процессор для AM5-платформы. 12 ядер / 24 потока, частота до 5.6 ГГц, TDP 170 Вт.',                                     29990.00,  'AMD',      'https://picsum.photos/seed/ryzen9/500/400',    true,  4),
(14, 'Kingston FURY Beast DDR5 32GB',   'Комплект оперативной памяти DDR5-6000 2×16 ГБ с RGB-подсветкой и профилем EXPO/XMP.',                                               8990.00,   'Kingston', 'https://picsum.photos/seed/ddr5/500/400',      true,  4);

-- Периферия
INSERT INTO products (id, name, description, price, brand, image_url, available, category_id) VALUES
(15, 'Logitech MX Keys S',              'Беспроводная клавиатура для профессионалов. Бесшумные клавиши, подсветка с датчиком освещённости, Easy-Switch для 3 устройств.',     9990.00,   'Logitech',     'https://picsum.photos/seed/mxkeys/500/400',     true,  5),
(16, 'Razer DeathAdder V3',             'Профессиональная игровая мышь. 59 г, оптический сенсор 30000 DPI, 8 программируемых кнопок.',                                        5990.00,   'Razer',        'https://picsum.photos/seed/deathadder/500/400', true,  5),
(17, 'SteelSeries Arctis Nova 7',       'Беспроводные игровые наушники с шумоподавлением. 2 беспроводных соединения, 38 часов автономности.',                                 12990.00,  'SteelSeries',  'https://picsum.photos/seed/arctis/500/400',     true,  5);

-- Смартфоны
INSERT INTO products (id, name, description, price, brand, image_url, available, category_id) VALUES
(18, 'Apple iPhone 16 Pro 256GB',       'Новейший iPhone с чипом A18 Pro, Ultra-Wide Diagonal дисплеем 6.3" и системой камер 48 Мп.',                                        99990.00,  'Apple',   'https://picsum.photos/seed/iphone16/500/400',   true,  6),
(19, 'Samsung Galaxy S25 Ultra 512GB',  'Флагман Samsung с встроенным S Pen. Display 6.9" Dynamic AMOLED 2X 120 Гц, Snapdragon 8 Elite, камера 200 Мп.',                     94990.00,  'Samsung', 'https://picsum.photos/seed/s25ultra/500/400',   true,  6),
(20, 'Xiaomi 14 Pro 256GB',             'Флагман Xiaomi с Leica-камерой. Snapdragon 8 Gen 3, HyperOS, зарядка 120 Вт, экран LTPO AMOLED 2K.',                                54990.00,  'Xiaomi',  'https://picsum.photos/seed/xiaomi14/500/400',   true,  6);

-- Характеристики MacBook Pro
INSERT INTO product_specs (spec_key, spec_value, product_id) VALUES
('Процессор',           'Apple M3 Pro, 11 ядер (5P + 6E)',     1),
('Оперативная память',  '18 GB Unified Memory',                 1),
('Накопитель',          '512 GB SSD',                           1),
('Дисплей',             '14.2" Liquid Retina XDR, 3024×1964',  1),
('Операционная система','macOS Sequoia',                        1),
('Время работы',        'До 18 часов',                          1),
('Вес',                 '1.61 кг',                              1),
('Порты',               '3× Thunderbolt 4, HDMI, SD, MagSafe', 1);

-- Характеристики ThinkPad X1 Carbon
INSERT INTO product_specs (spec_key, spec_value, product_id) VALUES
('Процессор',           'Intel Core Ultra 7 165U',              2),
('Оперативная память',  '32 GB LPDDR5X',                        2),
('Накопитель',          '1 TB SSD NVMe',                        2),
('Дисплей',             '14" IPS 2.8K, 400 нит',               2),
('Вес',                 '1.12 кг',                              2),
('Порты',               '2× Thunderbolt 4, 2× USB-A, HDMI',    2),
('Беспроводные сети',   'Wi-Fi 6E, Bluetooth 5.3',              2);

-- Характеристики ASUS ROG Zephyrus
INSERT INTO product_specs (spec_key, spec_value, product_id) VALUES
('Процессор',           'AMD Ryzen 9 8945HS',                   3),
('Видеокарта',          'NVIDIA GeForce RTX 4070 8 GB',         3),
('Оперативная память',  '32 GB DDR5-4800',                      3),
('Накопитель',          '1 TB SSD PCIe 4.0',                    3),
('Дисплей',             '14" OLED 2880×1800, 144 Гц',           3),
('Вес',                 '1.65 кг',                              3);

-- Характеристики Samsung Odyssey G5
INSERT INTO product_specs (spec_key, spec_value, product_id) VALUES
('Размер экрана',       '27 дюймов',                            9),
('Разрешение',          '2560×1440 (QHD)',                      9),
('Тип матрицы',         'VA, изгиб 1000R',                      9),
('Частота обновления',  '165 Гц',                               9),
('Время отклика',       '1 мс (MPRT)',                          9),
('Интерфейсы',          'DisplayPort 1.2, 2× HDMI 2.0',        9);

-- Характеристики RTX 4070
INSERT INTO product_specs (spec_key, spec_value, product_id) VALUES
('Видеопамять',         '12 GB GDDR6X',                        12),
('Шина памяти',         '192 бит',                             12),
('Частота GPU',         '2475 МГц (Boost)',                    12),
('TDP',                 '200 Вт',                              12),
('Разъёмы',             '3× DisplayPort 1.4a, HDMI 2.1',      12),
('Рекомендуемый БП',    '650 Вт',                              12);

-- Характеристики iPhone 16 Pro
INSERT INTO product_specs (spec_key, spec_value, product_id) VALUES
('Процессор',           'Apple A18 Pro',                       18),
('Дисплей',             '6.3" Super Retina XDR, 2622×1206',   18),
('Основная камера',     '48 Мп + 48 Мп ширик + 12 Мп 5x зум', 18),
('Фронтальная камера',  '12 Мп TrueDepth',                    18),
('Память',              '256 GB',                              18),
('Операционная система','iOS 18',                              18),
('Аккумулятор',         '3582 мАч',                            18),
('5G',                  'Да',                                  18);

-- сдвигаем счётчики ID чтобы новые записи не падали с конфликтом
ALTER TABLE categories    ALTER COLUMN id RESTART WITH 100;
ALTER TABLE products      ALTER COLUMN id RESTART WITH 100;
ALTER TABLE product_specs ALTER COLUMN id RESTART WITH 1000;
