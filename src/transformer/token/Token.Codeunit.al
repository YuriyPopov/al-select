codeunit 50102 Token
{

    var
        _type: Enum "Token Type";
        _value: Text;

    procedure Init(Type: Enum "Token Type")
    begin
        _type := Type;
        _value := '';
    end;

    procedure Init(Type: Enum "Token Type"; Value: Text)
    begin
        _type := Type;
        _value := Value;
    end;

    procedure Value(): Text
    begin
        exit(_value);
    end;

    procedure Type(): Enum "Token Type"
    begin
        exit(_type);
    end;

    procedure IsEOF(): Boolean
    begin
        exit(_type = "Token Type"::EOF);
    end;

    procedure Repr(): Text
    begin
        if _value <> '' then
            exit(StrSubstNo('%1 (%2)', Format(_type, 0, 9), _value))
        else
            exit(StrSubstNo('%1', Format(_type, 0, 9)));
    end;
}