// Requête Power Query : vw_HealthIndicators
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthIndicators = Source{[Schema="dbo",Item="vw_HealthIndicators"]}[Data]
in
    dbo_vw_HealthIndicators
