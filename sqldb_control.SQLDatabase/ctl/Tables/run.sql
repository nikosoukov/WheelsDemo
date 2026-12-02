CREATE TABLE [ctl].[run] (
    [run_id]          VARCHAR (64)    NOT NULL,
    [cadence_group]   NVARCHAR (32)   NOT NULL,
    [run_mode]        NVARCHAR (16)   NOT NULL,
    [triggered_by]    NVARCHAR (256)  NULL,
    [pipeline_run_id] NVARCHAR (64)   NULL,
    [status]          NVARCHAR (24)   NOT NULL,
    [started_at]      DATETIME2 (3)   NOT NULL,
    [ended_at]        DATETIME2 (3)   NULL,
    [message]         NVARCHAR (4000) NULL,
    CONSTRAINT [PK_run] PRIMARY KEY CLUSTERED ([run_id] ASC),
    CONSTRAINT [CK_run_mode] CHECK ([run_mode]=N'test' OR [run_mode]=N'force' OR [run_mode]=N'normal'),
    CONSTRAINT [CK_run_status] CHECK ([status]=N'Failed' OR [status]=N'SucceededWithSkips' OR [status]=N'Succeeded' OR [status]=N'Running')
);


GO

CREATE NONCLUSTERED INDEX [IX_run_cadence_status]
    ON [ctl].[run]([cadence_group] ASC, [status] ASC, [started_at] ASC);


GO

