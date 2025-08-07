codeunit 50101 Scanner
{
    var
        _stream: codeunit DotNet_Stream;
        _reader: Codeunit DotNet_BinaryReader;
        _currChar: Char;
        _nextChar: Char;

    procedure Init(Stream: InStream)
    begin
        _stream.FromInStream(Stream);
        _reader.BinaryReader(_stream);
        _currChar := 0;
        _nextChar := 0;
        Advance();
    end;

    procedure NextToken(var Token: Codeunit "Token"): Boolean
    begin
        case _currChar of
            0:
                exit(EndOfFile(Token));
            10, 11, 13, 32:
                Skip(Token);
            else
                exit(Identifier(Token));
        end;
    end;

    local procedure EndOfFile(var Token: Codeunit "Token"): Boolean
    begin
        Token.Init("Token Type"::EOF);
    end;

    local procedure Skip(var Token: Codeunit "Token"): Boolean
    begin
        Advance();
        exit(NextToken(Token));
    end;

    local procedure Identifier(var Token: Codeunit "Token"): Boolean
    var
        buffer: Text;
    begin
        while _currChar in ['a' .. 'z', 'A' .. 'Z', '_', '0' .. '9'] do begin
            buffer += _currChar;
            Advance();
        end;

        case buffer.ToUpper() of
            'SELECT':
                Token.Init("Token Type"::SELECT);
            'FROM':
                Token.Init("Token Type"::FROM);
            else
                Token.Init("Token Type"::IDENTIFIER, buffer);
        end;

        exit(true);
    end;

    local procedure Advance(): Boolean
    begin
        if EOS() then begin
            _currChar := _nextChar;
            _nextChar := 0;
            exit(_currChar = 0);
        end;

        if _nextChar = 0 then
            _currChar := _reader.ReadChar()
        else
            _currChar := _nextChar;

        if not EOS() then
            _nextChar := _reader.ReadChar();

        exit(true);
    end;

    local procedure EOS(): Boolean
    begin
        exit(_stream.Position() = _stream.Length());
    end;
}
