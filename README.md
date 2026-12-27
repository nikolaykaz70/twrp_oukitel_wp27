# TWRP для Oukitel WP27

Собранный TWRP для **Oukitel WP27** (MediaTek Helio G99 / MT6789, Android 12, A/B, recovery внутри `vendor_boot`).

Готовый образ `vendor_boot.img` собирается автоматически в **GitHub Actions** (вкладка **Actions → TWRP WP27 Final Ultimate**) и лежит в артефакте **TWRP-WP27-Image**.

## Прошивка

Загрузчик должен быть разблокирован (OEM unlock в настройках разработчика) — прошивка **стирает данные**.

1. Скачай артефакт **TWRP-WP27-Image** → внутри `vendor_boot.img`
2. Скопируй `vendor_boot.img` на ПК рядом с `fastboot`
3. Подключи телефон в режиме **fastboot**:
   - выключи телефон и зажми **Power + Громкость вниз**, либо
   - при включённом телефоне: `adb reboot bootloader`
4. Проверь, что телефон виден:
   ```bash
   fastboot devices
   ```
5. Прошей TWRP:
   ```bash
   fastboot --slot current flash vendor_boot vendor_boot.img
   ```
   Если выбьет ошибку — используй обычную команду:
   ```bash
   fastboot flash vendor_boot vendor_boot.img
   ```
6. **Сразу** зайди в recovery, не давая системе перезаписать vendor_boot:
   ```bash
   fastboot reboot recovery
   ```
7. Должен загрузиться TWRP. Сделай первый бэкап через **Backup**, чтобы проверить, что всё работает.

## Откат

Стоковую прошивку и SP Flash Tool бери в официальном Download Center OUKITEL:
https://oukitel.com/pages/download-center (раздел WP27)
