CREATE TABLE [ctl].[entity_dependency] (
    [entity_id]            INT           NOT NULL,
    [depends_on_entity_id] INT           NOT NULL,
    [created_at]           DATETIME2 (3) CONSTRAINT [DF_dep_created] DEFAULT (sysutcdatetime()) NOT NULL,
    CONSTRAINT [PK_entity_dependency] PRIMARY KEY CLUSTERED ([entity_id] ASC, [depends_on_entity_id] ASC),
    CONSTRAINT [CK_dep_not_self] CHECK ([entity_id]<>[depends_on_entity_id]),
    CONSTRAINT [FK_dep_entity] FOREIGN KEY ([entity_id]) REFERENCES [ctl].[entity] ([entity_id]),
    CONSTRAINT [FK_dep_upstream] FOREIGN KEY ([depends_on_entity_id]) REFERENCES [ctl].[entity] ([entity_id])
);


GO

