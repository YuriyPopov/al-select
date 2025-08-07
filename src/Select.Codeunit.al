codeunit 50100 Select
{
    var
        RecRef: RecordRef;

    procedure Init(SelectText: Text)
    begin

    end;

    procedure Read(): Boolean
    begin

    end;

    procedure RecordId(): RecordId
    begin
        exit(RecRef.RecordId());
    end;
}
