CREATE TABLE [ctl].[entity_source] (
    [entity_id]     INT            NOT NULL,
    [source_object] NVARCHAR (256) NOT NULL,
    [is_driver]     BIT            CONSTRAINT [DF_src_driver] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [PK_entity_source] PRIMARY KEY CLUSTERED ([entity_id] ASC, [source_object] ASC),
    CONSTRAINT [FK_src_entity] FOREIGN KEY ([entity_id]) REFERENCES [ctl].[entity] ([entity_id])
);


GO

