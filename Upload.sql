USE AgricultureDWH;
GO

-- Завантаження континентів
BULK INSERT [Dimensions].[dim_continent]
FROM 'C:\prog\AD\agriculture\stage\final\dim_continent_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження регіонів
BULK INSERT [Dimensions].[dim_region]
FROM 'C:\prog\AD\agriculture\stage\final\dim_region_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження категорій
BULK INSERT [Dimensions].[dim_category]
FROM 'C:\prog\AD\agriculture\stage\final\dim_category_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження WRB типів ґрунтів
BULK INSERT [Dimensions].[dim_wrb_soil_type]
FROM 'C:\prog\AD\agriculture\stage\final\dim_wrb_soil_type_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження FAO типів ґрунтів
BULK INSERT [Dimensions].[dim_fao_soil_type]
FROM 'C:\prog\AD\agriculture\stage\final\dim_fao_soil_type_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження часу
BULK INSERT [Dimensions].[dim_time]
FROM 'C:\prog\AD\agriculture\stage\final\dim_time_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження культур
BULK INSERT [Dimensions].[dim_crop]
FROM 'C:\prog\AD\agriculture\stage\final\dim_crop_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження ґрунтів
BULK INSERT [Dimensions].[dim_soil_type]
FROM 'C:\prog\AD\agriculture\stage\final\dim_soil_type_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження географії
BULK INSERT [Dimensions].[dim_geography]
FROM 'C:\prog\AD\agriculture\stage\final\dim_geography_final.csv'
WITH (
    FORMAT = 'CSV',
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO
select * from [Dimensions].[dim_geography]
-- Завантаження рівнів зрощення
BULK INSERT [Dimensions].[dim_irrigation_level]
FROM 'C:\prog\AD\agriculture\stage\final\dim_irrigation_level_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO


-- Завантаження факту зрошення
BULK INSERT [Facts].[Fact_Irrigation]
FROM 'C:\prog\AD\agriculture\stage\final\Fact_Irrigation_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO

-- Завантаження факту врожайності
BULK INSERT [Facts].[Fact_Crop_Yield]
FROM 'C:\prog\AD\agriculture\stage\final\Fact_Crop_Yield_final.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIRSTROW = 2,
    CODEPAGE = '65001'
);
GO
