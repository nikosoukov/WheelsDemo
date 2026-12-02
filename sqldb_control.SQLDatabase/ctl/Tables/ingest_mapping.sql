CREATE TABLE [ctl].[ingest_mapping] (
    [mapping_id]       INT            IDENTITY (1, 1) NOT NULL,
    [source_system]    NVARCHAR (64)  NOT NULL,
    [source_schema]    NVARCHAR (128) NULL,
    [source_table]     NVARCHAR (256) NOT NULL,
    [target_lakehouse] NVARCHAR (128) NOT NULL,
    [target_schema]    NVARCHAR (128) CONSTRAINT [DF_map_schema] DEFAULT (N'dbo') NOT NULL,
    [target_table]     NVARCHAR (256) NOT NULL,
    [load_type]        NVARCHAR (32)  NOT NULL,
    [watermark_column] NVARCHAR (128) NULL,
    [primary_keys]     NVARCHAR (512) NULL,
    [cdc_enabled]      BIT            CONSTRAINT [DF_map_cdc] DEFAULT ((0)) NOT NULL,
    [is_active]        BIT            CONSTRAINT [DF_map_active] DEFAULT ((1)) NOT NULL,
    [parallel_group]   INT            CONSTRAINT [DF_map_group] DEFAULT ((1)) NOT NULL,
    [extra_json]       NVARCHAR (MAX) NULL,
    [migrated_from]    NVARCHAR (256) NULL,
    [migrated_at]      DATETIME2 (3)  CONSTRAINT [DF_map_migrated] DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_ingest_mapping] PRIMARY KEY CLUSTERED ([mapping_id] ASC),
    CONSTRAINT [CK_map_extra_json] CHECK ([extra_json] IS NULL OR isjson([extra_json])=(1)),
    CONSTRAINT [UQ_ingest_mapping_target] UNIQUE NONCLUSTERED ([target_lakehouse] ASC, [target_schema] ASC, [target_table] ASC)
);


GO

