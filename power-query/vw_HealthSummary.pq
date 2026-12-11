// Requête Power Query : vw_HealthSummary
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    dbo_vw_HealthSummary = Source{[Schema="dbo",Item="vw_HealthSummary"]}[Data],
    #"Tableau croisé dynamique des colonnes supprimé" = Table.UnpivotOtherColumns(dbo_vw_HealthSummary, {"Annee", "RegionName"}, "Attribut", "Valeur"),
    #"Type modifié" = Table.TransformColumnTypes(#"Tableau croisé dynamique des colonnes supprimé",{{"Annee", Int64.Type}})
in
    #"Type modifié"
