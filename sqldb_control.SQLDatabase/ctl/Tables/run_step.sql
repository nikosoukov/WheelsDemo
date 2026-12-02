CREATE TABLE [ctl].[run_step] (
    [run_id]               VARCHAR (64)    NOT NULL,
    [entity_id]            INT             NOT NULL,
    [wave]                 INT             NOT NULL,
    [status]               NVARCHAR (16)   NOT NULL,
    [started_at]           DATETIME2 (3)   NULL,
    [ended_at]             DATETIME2 (3)   NULL,
    [rows_affected]        BIGINT          NULL,
    [error_message]        NVARCHAR (4000) NULL,
    [blocked_by_entity_id] INT             NULL,
    [attempt]              INT             CONSTRAINT [DF_step_attempt] DEFAULT ((0)) NOT NULL,
    [updated_at]           DATETIME2 (3)   CONSTRAINT [DF_step_updated] DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_run_step] PRIMARY KEY CLUSTERED ([run_id] ASC, [entity_id] ASC),
    CONSTRAINT [CK_step_status] CHECK ([status]=N'Skipped' OR [status]=N'Blocked' OR [status]=N'Failed' OR [status]=N'Succeeded' OR [status]=N'Running' OR [status]=N'Pending'),
    CONSTRAINT [FK_step_blocked_by] FOREIGN KEY ([blocked_by_entity_id]) REFERENCES [ctl].[entity] ([entity_id]),
    CONSTRAINT [FK_step_entity] FOREIGN KEY ([entity_id]) REFERENCES [ctl].[entity] ([entity_id]),
    CONSTRAINT [FK_step_run] FOREIGN KEY ([run_id]) REFERENCES [ctl].[run] ([run_id])
);


GO

CREATE NONCLUSTERED INDEX [IX_run_step_wave]
    ON [ctl].[run_step]([run_id] ASC, [wave] ASC, [status] ASC);


GO

