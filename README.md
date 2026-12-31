# Kuwata · Dental occlusion modelling

Kuwata is a Windows desktop prototype for dental technicians. It imports aligned jaw scans (STL/OBJ), models jaw motion and exports a calculated occlusal surface as STL. The [calculation library](src/Kuwata.Core) is independent of the WPF viewer, so developers can check the geometry without a scanner or patient data.

## Try the synthetic demo

[Windows previews](https://github.com/drismal/Kuwata/releases) · [First run in English and Russian](START.md) · [Changes](CHANGELOG.md)

Build from source below if no preview is available. Start a fresh session and choose **Файл → Демо / Synthetic demo**. Confirm the prompt to load landmarks without a scan. The example replaces the current case.

| Right-side angle | Expected |
| --- | ---: |
| Working | 20° |
| Balancing | 42.5° |
| Protrusive | 45° |
| Deployment | 117.5° |

[Regression test](tests/Kuwata.Core.Tests/DemoCaseTests.cs) checks these values after saving and reopening the case. Use synthetic data only. The UI is primarily in Russian.

## Contributing

Run `dotnet test tests/Kuwata.Core.Tests -c Release` with .NET 8. For a numerical change, include the input units, a worked example and a regression test. For UI changes, describe how to reproduce the change on Windows. Keep personal and clinical data out of commits and issues.

## License

The [MIT license](LICENSE) covers original project code and tests. It does not grant rights to third-party material, book excerpts in the method notes, or bundled dependencies. See the corresponding upstream licenses.


**Try a reference calculation** with the .NET 8 SDK from the repository root.

```sh
dotnet test tests/Kuwata.Core.Tests -c Release --filter FullyQualifiedName~ControlExample_Matches_HandCalculation
```

The [test](tests/Kuwata.Core.Tests/KuwataAnglesTests.cs) sets both sagittal paths to 45° and guidance angles to 40°, 40° and 45°. It checks the right working, balancing and protrusive slopes against 20°, 42.5° and 45°, respectively. This checks the implementation against a worked example and does not establish clinical validity.

[Method notes (RU)](docs/KUWATA_METHOD.md) · [Design decisions (RU)](docs/DECISIONS.md) · [Build and tests](https://github.com/drismal/Kuwata/actions/workflows/build.yml)

**Reporting a discrepancy** — [open an issue](https://github.com/drismal/Kuwata/issues/new) with synthetic inputs, units, expected and actual values, and the commit you tested. Please omit patient data and scans.

## Kuwata — функциональная окклюзионная поверхность по методике М. Куваты

Desktop-приложение (Windows, .NET 8, WPF) для зубного техника: по суставным параметрам пациента,
сведённой паре сканов челюстей и размерам центрального резца рассчитывает наклоны скатов
жевательных зубов по формулам Куваты и строит в 3D окклюзионную поверхность (кривые Шпее
и Уилсона) в системе координат артикулятора Amann Girrbach Artex CR.

Источник методики: M. Kuwata, *Color Atlas of Ceramo-Metal Technology*, Vol. I–II (1986).
Выписка формул — [`docs/KUWATA_METHOD.md`](docs/KUWATA_METHOD.md), принятые решения —
[`docs/DECISIONS.md`](docs/DECISIONS.md).

## Что умеет (v0.2)
- Импорт STL/OBJ: верхняя и нижняя челюсть (сведённый прикус), суставные головки из КТ.
- Перенос в систему артикулятора: сканы уже в ней / матрица лицевой дуги / по КТ
  (головки + орбитале, центр головки — подбор сферы) / средние значения (Бонвиль, Балквилл).
- Ориентиры указываются кликом по модели.
- Overbite/overjet — автоматически по сканам или по ориентирам, с ручной коррекцией.
- Формулы Куваты: WP, BP, P3, угол раскрытия, допуски по зубам 4–7, угол Беннета по Ханау.
- Анализатор Бродрика (ASP, MPSP/CPSP, OPSC, R = 4″), кривая Уилсона, 3D-поверхность.
- Кинематика Artex CR: протрузия, латеротрузия (RC = 0, Беннет), ретрузия в пределах long centric;
  анимация нижней челюсти в 3D.
- Динамическая проверка по Кувате: наклон траекторий бугров 6 в кинематике против WP / BP / P3 по формулам.
- Проверка контактов: протрузия — без контактов жевательных; латеротрузия — без балансирующих
  и без рабочего 7, групповая функция на рабочей стороне; ретрузия — без интерференций в пределах LC.
- 3D-просмотр со слоями, отчёт, проект в одном файле `*.kwp`.
- Экспорт STL в координатах исходных сканов (exocad / 3Shape) или артикулятора,
  JSON с настройками Artex CR и матрицей переноса.

## Ограничения текущей версии
Адаптация зубов из библиотеки, виртуальный FGP для верхних зубов, просмотр DICOM.

## Сборка
```
dotnet test tests/Kuwata.Core.Tests     # ядро — собирается и тестируется на любой ОС
dotnet run --project src/Kuwata.App     # приложение — только Windows
```
После успешной сборки [GitHub Actions](https://github.com/drismal/Kuwata/actions/workflows/build.yml) сохраняет `Kuwata-win-x64` на ограниченный срок. Если срок истёк, используйте команды выше.

## Система координат
X — вправо (сторона пациента), Y — вперёд, Z — вверх, мм. Начало — середина шарнирной оси.
Горизонталь XY — ось-орбитальная плоскость; все углы Куваты отсчитываются от неё.

## Структура
- `src/Kuwata.Core` — расчёты, геометрия, форматы, проект (без UI).
- `src/Kuwata.App` — WPF-приложение, 3D на HelixToolkit.
- `tests/Kuwata.Core.Tests` — тесты, включая контрольный пример (ССП 45°, A1 = A2 = 40°, A3 = 45°).
