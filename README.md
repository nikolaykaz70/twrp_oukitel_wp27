# TWRP для Oukitel WP27

Собранный TWRP для **Oukitel WP27** (MediaTek Helio G99 / MT6789, Android 13, A/B, recovery внутри `vendor_boot`).

## Скачать

**Готовый образ `vendor_boot.img`:** [Скачать с GitHub Releases](https://github.com/nikolaykaz70/twrp_oukitel_wp27/releases)

Образ пересобирается автоматически в **GitHub Actions** (вкладка **Actions → TWRP WP27 Final Ultimate**), и каждая успешная сборка публикуется как релиз.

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
