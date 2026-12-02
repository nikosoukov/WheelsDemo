CREATE TABLE [ctl].[fault_injection] (
    [entity_id]  INT            NOT NULL,
    [is_active]  BIT            CONSTRAINT [DF_fault_active] DEFAULT ((0)) NOT NULL,
    [note]       NVARCHAR (400) NULL,
    [updated_at] DATETIME2 (3)  CONSTRAINT [DF_fault_updated] DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_fault_injection] PRIMARY KEY CLUSTERED ([entity_id] ASC),
    CONSTRAINT [FK_fault_entity] FOREIGN KEY ([entity_id]) REFERENCES [ctl].[entity] ([entity_id])
);


GO

