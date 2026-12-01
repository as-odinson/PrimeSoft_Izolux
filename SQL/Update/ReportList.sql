-- 1 - Заказы
-- 2 - Отгрузка
-- 8 - Раскрой

exec sp_Rep     1, 21,   2,   'CostDeliv_IZO',                     'Стоимость доставки', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1, 81,   2,   'ProductionLoadManager_IZO',         'Загрузка производства ИЗО', '', 0, '', '', '', 3, 0, 0
exec sp_RepS    1, -10,  2,   'ProductionLoad_IZO',                'Загрузка производства ИЗО', ''
exec sp_Rep     1, -11,  2,   'ProductionWorkPlan_IZO',            'План работ производства',   '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1,  11,  2,   'AreaFilmByClients',                 'Расход пленки',   '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1,  11,  2,   'RasSegmentsByClient',               'Отчет по раскладке сегменты',   '', 0, '', '', '', 3, 0, 0
exec sp_Rep     1,  54,  2,   'PricePeriodByClient',               'Основыне цены по клиентно',   '', 0, '', '', '', 3, 0, 0
exec sp_RepS    1, -12,  2,   'ProductionPlanLoad_IZO',            'План загрузки производства ИЗО', ''
exec sp_Rep     1, -10,  2,   'ClientProduction_ByDateTypeGP',     'Объем производства по датам (по видам СП)',   '', 0, '', '', '', 3, 0, 0

exec sp_Rep     1, 92, 2,   'StatReport_TRIPLEX_GLASS_IZO',      'Статистика по закаленному триплексу', '', 0, '', '', '', 3, 0, 0

exec sp_RepS    1, 2, 0,    'RejectActShip_IZO',                 'Рекламация Выбраковка'
exec sp_RepS    8, 1, 0,    'SawTask_Statistic',                 'Статистика по раскроям ИЗО',                        '', 0, '', ''
exec sp_RepS    8,  300, 0, 'ArgonCams_IZO',                     'Камеры с аргоном ИЗО',                              '', 0, '', ''
exec sp_RepS    8,  302, 0, 'ProductionLoadByPeriod_IZO',        'Загрузка производства по дням',                     '', 0, '', ''

exec sp_Rep     8, 20, 0,  'SawManufAndShip_IZO_NEW',           'Проверка изготовления и вывоза продукции', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 20, 0,  'OutputOverPeriod',                  'Выработка за период', '', 0, '', '', '', 3, 0, 0
exec sp_RepS    8, 21, 0,  'GlassWasteByProduction',            'Процент отхода по продукции за перод',     '', 0, '', ''
exec sp_Rep     8, 22, 0,  'ProductionLoad_IZO',                'Загрузка производства ИЗО',                    '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 23, 0,  'SawManufAndShip_IZO',               'Проверка изготовления и вывоза продукции (с фильтром)', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 23, 0,  'SawTaskWorkBySector',               'Готовность продукции', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 24, 0,  'SawTaskCutTemperStatus',            'Готовность резки и закалки', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 25, 0,  'SawTaskUseGlass',                   'Частота использования стекла в раскроях', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 26, 0,  'ProductionWorkPlan_IZO',            'План работ производства',                    '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 27, 0,  'SawTaskWorkBySectorUE',             'Расчёт зарплаты', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 28, 0,  'SawTaskWorkShipmentUE',             'Расчёт зарплаты (отгрузка)', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 29, 0,  'SawTaskWorkByAssemblyLine',         'Готовность по линиям', '', 0, '', '', '', 3, 0, 0
exec sp_Rep     8, 30, 0,  'SawTaskWorkBySectorUE_Grouped',     'Расчёт зарплаты за период', '', 0, '', '', '', 3, 0, 0


exec sp_Rep      8, 20, 0,  'SawGlassStatistics_IZO',           'Раскрой стекла', '', 0, '', '', '', 3, 0, 0
exec sp_RepS     8, 311, 0, 'SawTaskUE_Period_Detail_Cut_IZO', 'Расчёт зарплаты резка (проверить)',      '', 0
exec sp_RepS     8, 312, 0, 'SawTaskUE_Period_Detail_ZAK_IZO', 'Расчёт зарплаты закалка (проверить)',    '', 0
exec sp_RepS     8, 313, 0, 'SawTaskUE_Period_Detail_Cut_Assembly_IZO',   'Расчёт зарплаты сборка (проверить)',   '', 0

exec sp_Rep      2, 37, 0, 'Etiket_IZO_Ship',                   'Этикетка ИЗО', '', 0, '', '', '', 3, 0, 0

-- Склад
exec sp_RepS    10, 73, 0, 'MaterialsWithDateGap',               'Материалы разделенные датой',    'exec sp_GetMaterialsWithDateGap #@BegDate@#, #@EndDate@#', 101, '', '', null, 1
exec sp_RepS    10, 73, 0, 'DepTurn_DepList_Izolux',             'Остатки на дату бух',            'exec sp_GetRest_DepTurnDepList #@idSubDivision@#, #@DocDate@#, 0', 101, '', '', null, 1
exec sp_RepS    10, 73, 0, 'DepTurn_AllDepList_Izolux',          'Остатки на дату',                'exec sp_GetRest_DepTurnDepList_0_2 #@idSubDivision@#, #@DocDate@#, 0', 101, '', '', null, 1

exec sp_RepS    10, 74, 0, 'PendingDepTrans',                    'Не списанные заказы за период',  'exec sp_GetPendingDepTrans_IZO #@BegDate@#, #@EndDate@#, #@idSubDivision@#',    101, '', '', 0, 0


-- ВКЛ
--update ReportList set bShowInMenu = 1 where RepName = 'StatReport_TRIPLEX_GLASS_IZO'
--update ReportList set bShowInMenu = 1 where RepName in 
--(
--'SawTaskWorkShipmentUE'
--)
go
