// Requête Power Query : vw_HealthYoY_TotalMaroc
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthYoY_TotalMaroc = Source{[Schema="dbo",Item="vw_HealthYoY_TotalMaroc"]}[Data]
in
    dbo_vw_HealthYoY_TotalMaroc
