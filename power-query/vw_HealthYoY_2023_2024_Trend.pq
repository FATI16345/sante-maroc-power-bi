// Requête Power Query : vw_HealthYoY_2023_2024_Trend
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthYoY_2023_2024_Trend = Source{[Schema="dbo",Item="vw_HealthYoY_2023_2024_Trend"]}[Data],
    #"Lignes filtrées" = Table.SelectRows(dbo_vw_HealthYoY_2023_2024_Trend, each ([RegionName] = "Berrechid"))
in
    #"Lignes filtrées"
