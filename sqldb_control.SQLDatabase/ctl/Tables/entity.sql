CREATE TABLE [ctl].[entity] (
    [entity_id]        INT            IDENTITY (1, 1) NOT NULL,
    [entity_name]      NVARCHAR (128) NOT NULL,
    [domain]           NVARCHAR (64)  NOT NULL,
    [tier]             NVARCHAR (16)  NOT NULL,
    [layer]            NVARCHAR (16)  NOT NULL,
    [load_pattern]     NVARCHAR (32)  NOT NULL,
    [target_warehouse] NVARCHAR (128) NOT NULL,
    [target_proc]      NVARCHAR (256) NOT NULL,
    [cadence_group]    NVARCHAR (32)  NOT NULL,
    [is_active]        BIT            CONSTRAINT [DF_entity_is_active] DEFAULT ((1)) NOT NULL,
    [sla_minutes]      INT            CONSTRAINT [DF_entity_sla] DEFAULT ((1440)) NOT NULL,
    [owner]            NVARCHAR (256) NULL,
    [created_at]       DATETIME2 (3)  CONSTRAINT [DF_entity_created] DEFAULT (sysutcdatetime()) NOT NULL,
    [updated_at]       DATETIME2 (3)  CONSTRAINT [DF_entity_updated] DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_entity] PRIMARY KEY CLUSTERED ([entity_id] ASC),
    CONSTRAINT [CK_entity_cadence] CHECK ([cadence_group]=N'weekly' OR [cadence_group]=N'daily' OR [cadence_group]=N'hourly' OR [cadence_group]=N'micro_15m'),
    CONSTRAINT [CK_entity_layer] CHECK ([layer]=N'bronze' OR [layer]=N'silver' OR [layer]=N'gold'),
    CONSTRAINT [CK_entity_load_pattern] CHECK ([load_pattern]=N'full_rebuild' OR [load_pattern]=N'multi_source_fact' OR [load_pattern]=N'incr_fact' OR [load_pattern]=N'scd2' OR [load_pattern]=N'scd1'),
    CONSTRAINT [CK_entity_sla] CHECK ([sla_minutes]>(0)),
    CONSTRAINT [CK_entity_target_proc] CHECK ([target_proc] like N'[a-z]%.[a-z]%' AND NOT [target_proc] like N'%[;''" ]%'),
    CONSTRAINT [CK_entity_tier] CHECK ([tier]=N'regulated' OR [tier]=N'standard'),
    CONSTRAINT [UQ_entity_name] UNIQUE NONCLUSTERED ([entity_name] ASC)
);


GO

