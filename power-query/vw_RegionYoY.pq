// Requête Power Query : vw_RegionYoY
let
    Source = Sql.Database(
        "localhost\SQLEXPRESS",     // اسم السيرفر
        "BI_Sante",                      // اسم قاعدة البيانات
        [Query = "SELECT * FROM dbo.vw_RegionYoY"]  // استعلام مباشر
    )
in
    Source
