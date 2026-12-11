// Requête Power Query : vw_HealthYoY
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthYoY = Source{[Schema="dbo",Item="vw_HealthYoY"]}[Data]
in
    dbo_vw_HealthYoY
