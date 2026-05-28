-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Май 28 2026 г., 22:43
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `hlebzavod_db`
--

-- --------------------------------------------------------

--
-- Структура таблицы `materialy`
--

CREATE TABLE `materialy` (
  `id` int(11) NOT NULL,
  `naimenovanie` varchar(200) NOT NULL,
  `ed_izm` varchar(20) NOT NULL,
  `tsena` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `materialy`
--

INSERT INTO `materialy` (`id`, `naimenovanie`, `ed_izm`, `tsena`) VALUES
(1, 'Мука пшеничная в/с', 'кг', 42.00),
(2, 'Дрожжи сухие', 'кг', 380.00),
(3, 'Соль пищевая', 'кг', 18.00),
(4, 'Масло подсолнечное', 'л', 95.00),
(5, 'Изюм', 'кг', 350.00),
(6, 'Упаковка хлебная', 'шт', 3.50),
(7, 'Упаковка для булочек', 'шт', 2.00);

-- --------------------------------------------------------

--
-- Структура таблицы `polzovateli`
--

CREATE TABLE `polzovateli` (
  `id` int(11) NOT NULL,
  `login` varchar(100) NOT NULL,
  `parol` varchar(255) NOT NULL,
  `rol` enum('Администратор','Пользователь') NOT NULL DEFAULT 'Пользователь',
  `zablokirovan` tinyint(1) NOT NULL DEFAULT 0,
  `popytki` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `polzovateli`
--

INSERT INTO `polzovateli` (`id`, `login`, `parol`, `rol`, `zablokirovan`, `popytki`) VALUES
(1, 'admin', 'SHA256_ADMIN_HASH', 'Администратор', 0, 0),
(2, 'user', 'SHA256_USER_HASH', 'Пользователь', 0, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `produktsiya`
--

CREATE TABLE `produktsiya` (
  `id` int(11) NOT NULL,
  `naimenovanie` varchar(200) NOT NULL,
  `ed_izm` varchar(20) NOT NULL,
  `tsena` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `produktsiya`
--

INSERT INTO `produktsiya` (`id`, `naimenovanie`, `ed_izm`, `tsena`) VALUES
(1, 'Хлеб белый пшеничный 500г', 'шт', 35.00),
(2, 'Батон нарезной 400г', 'шт', 38.00),
(3, 'Булочка с изюмом 100г', 'шт', 22.00),
(4, 'Пирог яблочный 300г.', 'шт', 65.00);

-- --------------------------------------------------------

--
-- Структура таблицы `sostav_spetsifikatsii`
--

CREATE TABLE `sostav_spetsifikatsii` (
  `id` int(11) NOT NULL,
  `spetsifikatsiya_id` int(11) NOT NULL,
  `material_id` int(11) NOT NULL,
  `norma_rashoda` decimal(10,4) NOT NULL DEFAULT 0.0000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `sostav_spetsifikatsii`
--

INSERT INTO `sostav_spetsifikatsii` (`id`, `spetsifikatsiya_id`, `material_id`, `norma_rashoda`) VALUES
(1, 1, 1, 0.5500),
(2, 1, 2, 0.0050),
(3, 1, 3, 0.0100),
(4, 1, 4, 0.0200),
(5, 1, 6, 1.0000),
(6, 2, 1, 0.4000),
(7, 2, 2, 0.0040),
(8, 2, 3, 0.0080),
(9, 2, 4, 0.0150),
(10, 2, 6, 1.0000),
(11, 3, 1, 0.0900),
(12, 3, 2, 0.0010),
(13, 3, 3, 0.0020),
(14, 3, 5, 0.0150),
(15, 3, 7, 1.0000);

-- --------------------------------------------------------

--
-- Структура таблицы `sostav_zakaza`
--

CREATE TABLE `sostav_zakaza` (
  `id` int(11) NOT NULL,
  `zakaz_id` int(11) NOT NULL,
  `produktsiya_id` int(11) NOT NULL,
  `kolichestvo` decimal(10,3) NOT NULL DEFAULT 0.000,
  `tsena` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `sostav_zakaza`
--

INSERT INTO `sostav_zakaza` (`id`, `zakaz_id`, `produktsiya_id`, `kolichestvo`, `tsena`) VALUES
(13, 1, 1, 50.000, 35.00),
(14, 1, 2, 30.000, 38.00),
(15, 1, 3, 40.000, 22.00);

-- --------------------------------------------------------

--
-- Структура таблицы `spetsifikatsii`
--

CREATE TABLE `spetsifikatsii` (
  `id` int(11) NOT NULL,
  `naimenovanie` varchar(200) NOT NULL,
  `produktsiya_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `spetsifikatsii`
--

INSERT INTO `spetsifikatsii` (`id`, `naimenovanie`, `produktsiya_id`) VALUES
(1, 'Основной белый хлеб', 1),
(2, 'Батон нарезной стандарт', 2),
(3, 'Булочка с изюмом стандарт', 3);

-- --------------------------------------------------------

--
-- Структура таблицы `zakazchiki`
--

CREATE TABLE `zakazchiki` (
  `id` varchar(20) NOT NULL,
  `naimenovanie` varchar(255) NOT NULL,
  `inn` varchar(20) DEFAULT NULL,
  `adres` varchar(300) DEFAULT NULL,
  `telefon` varchar(30) DEFAULT NULL,
  `yavl_postavshch` tinyint(1) NOT NULL DEFAULT 0,
  `yavl_pokupatelem` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `zakazchiki`
--

INSERT INTO `zakazchiki` (`id`, `naimenovanie`, `inn`, `adres`, `telefon`, `yavl_postavshch`, `yavl_pokupatelem`) VALUES
('000000001', 'ООО \"Продукты плюс\"', '3445678901', 'г. Волгоград, ул. Ленина, 45', '+79034561234', 0, 1),
('000000002', 'ООО \"Сеть магазинов Авоська\"', '5034512678', 'г. Воронеж, пр. Революции, 17', '+79205671289', 0, 1),
('000000003', 'ООО \"Зерновая компания\"', '4811023456', 'г. Саратов, ул. Рабочая, 89', '+79173456789', 1, 0),
('000000004', 'ООО \"АгроСнаб\"', '6323021498', 'г. Самара, ул. Победы, 3', '+79276543210', 1, 1),
('000000005', 'ИП Смирнова Ирина Александровна', '234512678901', 'г. Пенза, ул. Гагарина, 12', '+79158765432', 0, 1),
('000000006', 'ООО \"Торговый дом Восток\"', '7728112345', 'г. Москва, ул. Таганская, 56', '+79991234567', 1, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `zakazy`
--

CREATE TABLE `zakazy` (
  `id` int(11) NOT NULL,
  `nomer` varchar(50) NOT NULL,
  `data_zakaza` date NOT NULL,
  `zakazchik_id` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `zakazy`
--

INSERT INTO `zakazy` (`id`, `nomer`, `data_zakaza`, `zakazchik_id`) VALUES
(1, '1', '2025-05-12', '000000001');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `materialy`
--
ALTER TABLE `materialy`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `polzovateli`
--
ALTER TABLE `polzovateli`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login` (`login`);

--
-- Индексы таблицы `produktsiya`
--
ALTER TABLE `produktsiya`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `sostav_spetsifikatsii`
--
ALTER TABLE `sostav_spetsifikatsii`
  ADD PRIMARY KEY (`id`),
  ADD KEY `spetsifikatsiya_id` (`spetsifikatsiya_id`),
  ADD KEY `material_id` (`material_id`);

--
-- Индексы таблицы `sostav_zakaza`
--
ALTER TABLE `sostav_zakaza`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produktsiya_id` (`produktsiya_id`),
  ADD KEY `zakaz_id` (`zakaz_id`);

--
-- Индексы таблицы `spetsifikatsii`
--
ALTER TABLE `spetsifikatsii`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produktsiya_id` (`produktsiya_id`);

--
-- Индексы таблицы `zakazchiki`
--
ALTER TABLE `zakazchiki`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `zakazy`
--
ALTER TABLE `zakazy`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zakazchik_id` (`zakazchik_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `materialy`
--
ALTER TABLE `materialy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `polzovateli`
--
ALTER TABLE `polzovateli`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `produktsiya`
--
ALTER TABLE `produktsiya`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `sostav_spetsifikatsii`
--
ALTER TABLE `sostav_spetsifikatsii`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `sostav_zakaza`
--
ALTER TABLE `sostav_zakaza`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `spetsifikatsii`
--
ALTER TABLE `spetsifikatsii`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `zakazy`
--
ALTER TABLE `zakazy`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `sostav_spetsifikatsii`
--
ALTER TABLE `sostav_spetsifikatsii`
  ADD CONSTRAINT `sostav_spetsifikatsii_ibfk_1` FOREIGN KEY (`spetsifikatsiya_id`) REFERENCES `spetsifikatsii` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sostav_spetsifikatsii_ibfk_2` FOREIGN KEY (`material_id`) REFERENCES `materialy` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `sostav_zakaza`
--
ALTER TABLE `sostav_zakaza`
  ADD CONSTRAINT `sostav_zakaza_ibfk_2` FOREIGN KEY (`produktsiya_id`) REFERENCES `produktsiya` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `sostav_zakaza_ibfk_3` FOREIGN KEY (`zakaz_id`) REFERENCES `zakazy` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `spetsifikatsii`
--
ALTER TABLE `spetsifikatsii`
  ADD CONSTRAINT `spetsifikatsii_ibfk_1` FOREIGN KEY (`produktsiya_id`) REFERENCES `produktsiya` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `zakazy`
--
ALTER TABLE `zakazy`
  ADD CONSTRAINT `zakazy_ibfk_1` FOREIGN KEY (`zakazchik_id`) REFERENCES `zakazchiki` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
