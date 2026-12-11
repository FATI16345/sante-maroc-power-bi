// Requête Power Query : Fact_HealthIndicators
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_Fact_HealthIndicators = Source{[Schema="dbo",Item="Fact_HealthIndicators"]}[Data],
    #"Lignes filtrées" = Table.SelectRows(dbo_Fact_HealthIndicators, each true)
in
    #"Lignes filtrées"
