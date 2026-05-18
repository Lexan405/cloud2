# Домашнее задание к занятию «Вычислительные мощности. Балансировщики нагрузки»

---

## Файлы проекта

- [`main.tf`](yc-lamp-lb/main.tf) - основные ресурсы инфраструктуры
- [`providers.tf`](yc-lamp-lb/providers.tf) - настройка провайдеров (Yandex Cloud, Time)
- [`variables.tf`](yc-lamp-lb/variables.tf) - объявление переменных
- [`outputs.tf`](yc-lamp-lb/outputs.tf) - выходные значения (IP-адреса)

`terraform.tfvars` - значения переменных


## Документация

### Проверка публичного доступа к картинке

![Скриншот 1:](screnshot/1.png)

### Проверка Health Check балансировщика

![Скриншот 2:](screnshot/2.png)

### Проверка веб-страницы

![Скриншот 3:](screnshot/3.png)

### Тест отказоустойчивости

![Скриншот 4:](screnshot/4.png)