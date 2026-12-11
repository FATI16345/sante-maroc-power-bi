// Requête Power Query : Dim_Region
let
    Source = Dim_Region_raw,
    // تنظيف سريع: إزالة NBSP وTAB و CR/LF و Trim
    CleanText = (t as text) as text =>
        let
            s0 = if t = null then "" else t,
            s1 = Text.Replace(s0, Character.FromNumber(160), ""),
            s2 = Text.Replace(s1, Character.FromNumber(9),   ""),
            s3 = Text.Replace(s2, Character.FromNumber(13),  ""),
            s4 = Text.Replace(s3, Character.FromNumber(10),  ""),
            s5 = Text.Trim(s4)
        in s5,
    #"Colonne Nettoyée" =
        Table.TransformColumns(
            Source,
            {{"RegionName", each CleanText(_), type text}}
        ),
    #"Filtrer vides et Total" =
        Table.SelectRows(#"Colonne Nettoyée",
            each [RegionName] <> null and [RegionName] <> "" and [RegionName] <> "Total"),
    #"Personnalisée ajoutée" = Table.AddColumn(#"Filtrer vides et Total", "RegionClean", each [RegionName] & ", Maroc"),
    #"Personnalisée ajoutée1" = Table.AddColumn(#"Personnalisée ajoutée", "Personnalisé", each "Morocco"),
    #"Colonnes renommées" = Table.RenameColumns(#"Personnalisée ajoutée1",{{"Personnalisé", "Country"}}),
    #"Lignes filtrées" = Table.SelectRows(#"Colonnes renommées", each true)
in
    #"Lignes filtrées"
