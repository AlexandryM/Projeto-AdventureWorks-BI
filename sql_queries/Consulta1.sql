SELECT 
    p.Name AS Nome, 
    pc.Name AS Categoria,
    SUM(sales.LineTotal) AS Receita_Total,
    ph.LargePhoto -- Esta é a coluna com a imagem binária
FROM Production.Product p
    INNER JOIN Production.ProductSubcategory ps ON p.ProductSubcategoryID = ps.ProductSubcategoryID
    INNER JOIN Production.ProductCategory pc ON ps.ProductCategoryID = pc.ProductCategoryID
    INNER JOIN Sales.SalesOrderDetail sales ON p.ProductID = sales.ProductID
    INNER JOIN Sales.SalesOrderHeader oh ON sales.SalesOrderID = oh.SalesOrderID
    -- Ligação para chegar na foto
    INNER JOIN Production.ProductProductPhoto pph ON p.ProductID = pph.ProductID
    INNER JOIN Production.ProductPhoto ph ON pph.ProductPhotoID = ph.ProductPhotoID

WHERE oh.OrderDate BETWEEN '20140101' AND '20141231'
GROUP BY p.Name, pc.Name, ph.LargePhoto
ORDER BY Receita_Total DESC;