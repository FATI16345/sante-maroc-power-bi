// Requête Power Query : vw_HealthYoY_2022_2023_WithTotal
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthYoY_2022_2023_WithTotal = Source{[Schema="dbo",Item="vw_HealthYoY_2022_2023_WithTotal"]}[Data]
in
    dbo_vw_HealthYoY_2022_2023_WithTotal
