// Requête Power Query : vw_RegionYearTotals
let
    Source = Sql.Database("localhost\SQLEXPRESS", "BI_Sante", [Query="SELECT * FROM dbo.vw_RegionYearTotals"])
in
    Source
