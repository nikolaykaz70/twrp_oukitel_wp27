# TWRP для Oukitel WP27

Готовый device tree для сборки TWRP под **Oukitel WP27** (MediaTek Helio G99 / MT6789, Android 12, A/B, recovery внутри `vendor_boot`, boot header v4).

## Что в этом репозитории

| Файл | Назначение |
|---|---|
| `BoardConfig.mk` | Конфиг сборки, эталон для mt6789 (взяты смещения из стокового vendor_boot) |
| `twrp_WP27.mk` | Product-файл (включены dynamic partitions для A/B) |
| `AndroidProducts.mk` | Регистрация product |
| `recovery.fstab` | Карта разделов WP27 (super, metadata, userdata FBE, A/B слоты) |
| `prebuilt/dtb.img` | DTB, извлечённый из стокового vendor_boot |
| `.github/workflows/main.yml` | Автосборка в GitHub Actions (ветка twrp-12.1) |

## Как собрать

1. Залей этот репозиторий на GitHub (или замени файлы в своём `nikolaykaz70/twrp_oukitel_wp27`)
2. Открой вкладку **Actions → TWRP WP27 Final Ultimate → Run workflow** (или сделай пустой push — workflow запустится сам)
3. Дождись завершения сборки (~1–1.5 часа)
4. Скачай артефакт **TWRP-WP27-Image** → внутри лежит `vendor_boot.img`

## Как прошить (bootloader уже разблокирован)

Подключи телефон в режим fastboot (зажми питание+громкость- или `adb reboot bootloader`):

```bash
fastboot devices
# прошиваем в активный слот (обычно _a)
fastboot --slot current flash vendor_boot vendor_boot.img
# или, если нужно явно:
fastboot flash vendor_boot vendor_boot.img

# загрузка в TWRP
fastboot reboot recovery
```

Если после этого система перезаписывает vendor_boot при загрузке — заходи в recovery комбинацией клавиш сразу после прошивки, не давая системе загрузиться.

## Если сборка упадёт

Скачай артефакт **build-log** и посмотри последние ~100 строк ошибки — обычно там видно, чего не хватает. Частые проблемы:

- `mkbootimg` не понимает header v4 → проверь, что манифест именно `twrp-12.1` (в `main.yml`)
- ошибки про `dtb` → проверь, что `prebuilt/dtb.img` на месте и не пустой (173 КБ)
- ошибки про ключи/подписи при прошивке через SP Flash Tool («TEE key write») — это про полную прошивку, TWRP через fastboot это не затрагивает

## Откат

Стоковую прошивку WP27 бери в официальном Download Center OUKITEL:
https://oukitel.com/pages/download-center (раздел WP27 → Software / SP Flash Tool).
