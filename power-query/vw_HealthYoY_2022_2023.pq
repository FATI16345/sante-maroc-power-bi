// Requête Power Query : vw_HealthYoY_2022_2023
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthYoY_2022_2023 = Source{[Schema="dbo",Item="vw_HealthYoY_2022_2023"]}[Data]
in
    dbo_vw_HealthYoY_2022_2023
