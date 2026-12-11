// Requête Power Query : Dim_Temps
let
     
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante"),
    Navigation = Source{[Schema="dbo", Item="Dim_Temps"]}[Data],

    #"Colonnes renommées" = Navigation
in
    #"Colonnes renommées"
