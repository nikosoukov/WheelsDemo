CREATE TABLE [ctl].[silver_readiness] (
    [source_object]        NVARCHAR (256) NOT NULL,
    [ready_through_ts]     DATETIME2 (6)  NOT NULL,
    [bronze_silver_run_id] NVARCHAR (64)  NULL,
    [updated_at]           DATETIME2 (3)  CONSTRAINT [DF_ready_updated] DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_silver_readiness] PRIMARY KEY CLUSTERED ([source_object] ASC)
);


GO

