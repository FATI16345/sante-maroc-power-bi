// Requête Power Query : Dim_Region_raw
let
    Source =
        Sql.Database(
            "localhost\SQLEXPRESS",
            "BI_Sante",
            [Query="SELECT RegionKey, RegionName FROM dbo.Dim_Region"]
        ),
    #"Changed Type" =
        Table.TransformColumnTypes(Source,{{"RegionKey", Int64.Type},{"RegionName", type text}})
in
    #"Changed Type"
