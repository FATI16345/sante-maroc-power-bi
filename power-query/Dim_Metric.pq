// Requête Power Query : Dim_Metric
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_Dim_Metric = Source{[Schema="dbo",Item="Dim_Metric"]}[Data],
    #"Colonnes supprimées" = Table.RemoveColumns(dbo_Dim_Metric,{"Unit"})
in
    #"Colonnes supprimées"
