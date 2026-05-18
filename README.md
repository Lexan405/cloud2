# Домашнее задание к занятию «Вычислительные мощности. Балансировщики нагрузки»

---

## Файлы проекта

- [`main.tf`](yc-lamp-lb/main.tf) - основные ресурсы инфраструктуры
- [`providers.tf`](yc-lamp-lb/providers.tf) - настройка провайдеров (Yandex Cloud, Time)
- [`variables.tf`](yc-lamp-lb/variables.tf) - объявление переменных
- [`outputs.tf`](yc-lamp-lb/outputs.tf) - выходные значения (IP-адреса)

`terraform.tfvars` - значения переменных


## Документация

![Скриншот 1: Проверка публичного доступа к картинке](screnshot/1.png)

![Скриншот 2: Проверка Health Check балансировщика](screnshot/2.png)

![Скриншот 3: Проверка веб-страницы](screnshot/3.png)

![Скриншот 4: Тест отказоустойчивости](screnshot/4.png)