-- ��������� ���� �����
CREATE DATABASE AgricultureDWH
GO
USE AgricultureDWH
GO

-- ��������� ���� ��� �������� ����������
GO
CREATE SCHEMA [Dimensions]; -- ����������� (�����)
GO
CREATE SCHEMA [Facts];      -- ������� �����
GO


-- ==========================================
-- ���Ĳ�: ��̲�� (DIMENSIONS)
-- ==========================================

-- ������� [dim_time]
-- ���������:
-- [time_id], int, ������������� ����, PK
-- [year], int, ��
CREATE TABLE [Dimensions].[dim_time](
    [time_id] INT NOT NULL,
    [year] INT NOT NULL,
    CONSTRAINT [PK_dim_time] PRIMARY KEY CLUSTERED ([time_id])
);
GO

-- ���������� ���������
ALTER TABLE [Dimensions].[dim_time] WITH CHECK ADD CONSTRAINT [CK_dim_time_year] CHECK (([year] > 0));
GO


-- ������� [dim_region]
-- ���������:
-- [region_id], int, ������������� ������, PK
-- [region_name], nvarchar(100), ����� ������
CREATE TABLE [Dimensions].[dim_region](
    [region_id] INT NOT NULL,
    [region_name] NVARCHAR(100) NOT NULL,
    CONSTRAINT [PK_dim_region] PRIMARY KEY CLUSTERED ([region_id])
);
GO


-- ������� [dim_continent]
-- ���������:
-- [continent_id], int, ������������� ����������, PK
-- [continent_name], nvarchar(50), ����� ����������
CREATE TABLE [Dimensions].[dim_continent](
    [continent_id] INT NOT NULL,
    [continent_name] NVARCHAR(50) NOT NULL,
    CONSTRAINT [PK_dim_continent] PRIMARY KEY CLUSTERED ([continent_id])
);
GO


-- ������� [dim_category]
-- ���������:
-- [id_category], int, ������������� �������, PK
-- [name_category], nvarchar(255), ����� �������
CREATE TABLE [Dimensions].[dim_category](
    [id_category] INT NOT NULL,
    [name_category] NVARCHAR(255) NOT NULL,
    CONSTRAINT [PK_dim_category] PRIMARY KEY CLUSTERED ([id_category])
);
GO


-- ������� [dim_wrb_soil_type]
-- ���������:
-- [wrb_id], int, ������������� ������������ WRB, PK
-- [wrb_reference_soil_group], nvarchar(100), ���������� �����
-- [wrb_prefix_qualifiers], nvarchar(100), ��������
-- [wrb_suffix_qualifiers], nvarchar(100), �������
CREATE TABLE [Dimensions].[dim_wrb_soil_type](
    [wrb_id] INT NOT NULL,
    [wrb_reference_soil_group] NVARCHAR(100) NULL,
    [wrb_reference_soil_group_code] NVARCHAR(100) NULL,
    CONSTRAINT [PK_dim_wrb_soil_type] PRIMARY KEY CLUSTERED ([wrb_id])
);
GO


CREATE TABLE [Dimensions].[dim_fao_soil_type](
    [fao_id] INT NOT NULL,
    [major_group_code] NVARCHAR(50) NULL,
    [major_group] NVARCHAR(50) NULL,
    [soil_unit_code] NVARCHAR(50) NULL,
    [soil_unit] NVARCHAR(50) NULL,
    CONSTRAINT [PK_dim_fao_soil_type] PRIMARY KEY CLUSTERED ([fao_id])
);
GO


-- ������� [dim_irrigation_level]
-- ���������:
-- [id_level], int, ������������� ���� ��������, PK
-- [level_name], nvarchar(50), ����� ���� (����., 'High')
-- [low_range], int, ����� ����
-- [high_range], int, ������ ����
-- [valid_from], date, ���� ������� �����������
-- [valid_to], date, ���� ���� �����������
-- [is_current], bit, ��������� ��������� ������
CREATE TABLE [Dimensions].[dim_irrigation_level](
    [id_level] INT NOT NULL,
    [level_name] NVARCHAR(50) NOT NULL,
    [low_range] INT NULL,
    [high_range] INT NULL,
    [valid_from] DATE NULL,
    [valid_to] DATE NULL,
    [is_current] BIT NOT NULL DEFAULT 1,
    CONSTRAINT [PK_dim_irrigation_level] PRIMARY KEY CLUSTERED ([id_level])
);
GO


-- ������� [dim_crop]
-- ���������:
-- [crop_id], int, ������������� �������� (��� ������������� ����� ��������), PK
-- [crop_code_cpc], varchar(255), ��� CPC
-- [id_category], int, ��������� �� ��������, FK
-- [name_crop], nvarchar(255), ����� ��������
CREATE TABLE [Dimensions].[dim_crop](
    [crop_id] INT NOT NULL,
    [crop_code_cpc] VARCHAR(255) NULL,
    [id_category] INT NOT NULL,
    [name_crop] NVARCHAR(255) NOT NULL,
    CONSTRAINT [PK_dim_crop] PRIMARY KEY CLUSTERED ([crop_id])
);
GO


-- ������� [dim_soil_type]
-- ���������:
-- [soil_id], int, ������������� ���� ������, PK
-- [wrb_id], int, ��������� �� WRB, FK
-- [usda_id], int, ��������� �� USDA, FK
CREATE TABLE [Dimensions].[dim_soil_type](
    [soil_id] INT NOT NULL,
    [wrb_id] INT NULL,
    [fao_id] INT NULL,
    CONSTRAINT [PK_dim_soil_type] PRIMARY KEY CLUSTERED ([soil_id])
);
GO


-- ������� [dim_geography]
-- ���������:
-- [geo_id], int, ���������� ���� ���������, PK
-- [country_code], varchar(10), ��������� ���� (����., 'UKR')
-- [country_name], nvarchar(100), ����� �����
-- [country_area], float, �����
-- [id_region], int, ��������� �� �����, FK
-- [id_continent], int, ��������� �� ���������, FK
-- [valid_from], date, SCD2 �������
-- [valid_to], date, SCD2 �����
-- [is_current], bit, ��������� ��������� ������
CREATE TABLE [Dimensions].[dim_geography](
    [geo_id] INT NOT NULL,
    [country_code] VARCHAR(10) NOT NULL,
    [country_name] NVARCHAR(100) NOT NULL,
    [country_area] FLOAT NULL,
    [lantitute] FLOAT NULL,
    [longitude] FLOAT NULL,
    [id_region] INT NOT NULL,
    [id_continent] INT NOT NULL,
    [valid_from] DATE NULL,
    [valid_to] DATE NULL,
    [is_current] BIT NOT NULL DEFAULT 1,
    CONSTRAINT [PK_dim_geography] PRIMARY KEY CLUSTERED ([geo_id])
);
GO

-- ���������� ���������
ALTER TABLE [Dimensions].[dim_geography] WITH CHECK ADD CONSTRAINT [CK_dim_geography_area] CHECK ([country_area] >= 0);
GO


-- ==========================================
-- ���Ĳ�: ����� (FACTS)
-- ==========================================

-- ������� [Fact_Crop_Yield]
-- ���������:
-- [record_id], int, ������������� ������, PK
-- [time_id], int, ��������� �� ���, FK
-- [geo_id], int, ��������� �� ���������, FK
-- [crop_id], int, ��������� �� ��������, FK
-- [soil_id], int, ��������� �� �����, FK
-- ������� (FLOAT)
CREATE TABLE [Facts].[Fact_Crop_Yield](
    [record_id] INT NOT NULL,
    [time_id] INT NOT NULL,
    [geo_id] INT NOT NULL,
    [crop_id] INT NOT NULL,
    [soil_id] INT NOT NULL,
    [Harvested_Area_ha] FLOAT NULL,
    [Production_tonnes] FLOAT NULL,
    [Yield_tonnes_ha] FLOAT NULL,
    [Season_Precip_SUM_mm] FLOAT NULL,
    [Season_Temp_AVG_C] FLOAT NULL,
    [Season_Temp_MAX_C] FLOAT NULL,
    [Season_Temp_MIN_C] FLOAT NULL,
    CONSTRAINT [PK_Fact_Crop_Yield] PRIMARY KEY CLUSTERED ([record_id])
);
GO

-- ���������� ��������� ��� ������ (�������� �� ����'������� ����� �� ������)
ALTER TABLE [Facts].[Fact_Crop_Yield] WITH CHECK ADD CONSTRAINT [CK_CropYield_Area] CHECK ([Harvested_Area_ha] >= 0);
GO
ALTER TABLE [Facts].[Fact_Crop_Yield] WITH CHECK ADD CONSTRAINT [CK_CropYield_Production] CHECK ([Production_tonnes] >= 0);
GO


-- ������� [Fact_Irrigation]
-- ���������:
-- [irrigation_record_id], int, ������������� ������, PK
-- [time_id], int, ��������� �� ���, FK
-- [geo_id], int, ��������� �� ���������, FK
-- [id_level], int, ��������� �� ����� ��������, FK
-- ������� (FLOAT)
CREATE TABLE [Facts].[Fact_Irrigation](
    [irrigation_record_id] INT NOT NULL,
    [time_id] INT NOT NULL,
    [geo_id] INT NOT NULL,
    [id_level] INT NOT NULL,
    [Total_Agri_Area_ha] FLOAT NULL,
    [Irrigated_Area_ha] FLOAT NULL,
    [Actual_Irrigation_Pct] FLOAT NULL,
    CONSTRAINT [PK_Fact_Irrigation] PRIMARY KEY CLUSTERED ([irrigation_record_id])
);
GO

-- ���������� ��������� ��� ������
ALTER TABLE [Facts].[Fact_Irrigation] WITH CHECK ADD CONSTRAINT [CK_Irrigation_Area] CHECK ([Total_Agri_Area_ha] >= 0 AND [Irrigated_Area_ha] >= 0);
GO


-- ==========================================
-- ���Ĳ�: ������������ ��'��ʲ� (FOREIGN KEYS)
-- ==========================================

-- 1. ��������� (�����): [dim_geography].[id_region] -> [dim_region].[region_id]
ALTER TABLE [Dimensions].[dim_geography] WITH CHECK ADD CONSTRAINT [FK_geography_region] 
FOREIGN KEY([id_region]) REFERENCES [Dimensions].[dim_region] ([region_id]);
GO

-- 2. ��������� (���������): [dim_geography].[id_continent] -> [dim_continent].[continent_id]
ALTER TABLE [Dimensions].[dim_geography] WITH CHECK ADD CONSTRAINT [FK_geography_continent] 
FOREIGN KEY([id_continent]) REFERENCES [Dimensions].[dim_continent] ([continent_id]);
GO

-- 3. �������� (��������): [dim_crop].[id_category] -> [dim_category].[id_category]
ALTER TABLE [Dimensions].[dim_crop] WITH CHECK ADD CONSTRAINT [FK_crop_category] 
FOREIGN KEY([id_category]) REFERENCES [Dimensions].[dim_category] ([id_category]);
GO

-- 4. ����� (WRB): [dim_soil_type].[wrb_id] -> [dim_wrb_soil_type].[wrb_id]
ALTER TABLE [Dimensions].[dim_soil_type] WITH CHECK ADD CONSTRAINT [FK_soil_wrb] 
FOREIGN KEY([wrb_id]) REFERENCES [Dimensions].[dim_wrb_soil_type] ([wrb_id]);
GO

-- 5. ����� (USDA): [dim_soil_type].[usda_id] -> [dim_usda_soil_type].[usda_id]
ALTER TABLE [Dimensions].[dim_soil_type] WITH CHECK ADD CONSTRAINT [FK_soil_fao] 
FOREIGN KEY([fao_id]) REFERENCES [Dimensions].[dim_fao_soil_type] ([fao_id]);
GO

-- 6. ���� ���������� (���): [Fact_Crop_Yield].[time_id] -> [dim_time].[time_id]
ALTER TABLE [Facts].[Fact_Crop_Yield] WITH CHECK ADD CONSTRAINT [FK_FactYield_time] 
FOREIGN KEY([time_id]) REFERENCES [Dimensions].[dim_time] ([time_id]);
GO

-- 7. ���� ���������� (���������): [Fact_Crop_Yield].[geo_id] -> [dim_geography].[geo_id]
ALTER TABLE [Facts].[Fact_Crop_Yield] WITH CHECK ADD CONSTRAINT [FK_FactYield_geography] 
FOREIGN KEY([geo_id]) REFERENCES [Dimensions].[dim_geography] ([geo_id]);
GO

-- 8. ���� ���������� (��������): [Fact_Crop_Yield].[crop_id] -> [dim_crop].[crop_id]
ALTER TABLE [Facts].[Fact_Crop_Yield] WITH CHECK ADD CONSTRAINT [FK_FactYield_crop] 
FOREIGN KEY([crop_id]) REFERENCES [Dimensions].[dim_crop] ([crop_id]);
GO

-- 9. ���� ���������� (�����): [Fact_Crop_Yield].[soil_id] -> [dim_soil_type].[soil_id]
ALTER TABLE [Facts].[Fact_Crop_Yield] WITH CHECK ADD CONSTRAINT [FK_FactYield_soil] 
FOREIGN KEY([soil_id]) REFERENCES [Dimensions].[dim_soil_type] ([soil_id]);
GO

-- 10. ���� �������� (���): [Fact_Irrigation].[time_id] -> [dim_time].[time_id]
ALTER TABLE [Facts].[Fact_Irrigation] WITH CHECK ADD CONSTRAINT [FK_FactIrrigation_time] 
FOREIGN KEY([time_id]) REFERENCES [Dimensions].[dim_time] ([time_id]);
GO

-- 11. ���� �������� (���������): [Fact_Irrigation].[geo_id] -> [dim_geography].[geo_id]
ALTER TABLE [Facts].[Fact_Irrigation] WITH CHECK ADD CONSTRAINT [FK_FactIrrigation_geography] 
FOREIGN KEY([geo_id]) REFERENCES [Dimensions].[dim_geography] ([geo_id]);
GO

-- 12. ���� �������� (г���� ��������): [Fact_Irrigation].[id_level] -> [dim_irrigation_level].[id_level]
ALTER TABLE [Facts].[Fact_Irrigation] WITH CHECK ADD CONSTRAINT [FK_FactIrrigation_level] 
FOREIGN KEY([id_level]) REFERENCES [Dimensions].[dim_irrigation_level] ([id_level]);
GO