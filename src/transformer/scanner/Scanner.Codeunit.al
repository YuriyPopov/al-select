codeunit 50101 Scanner
{
    var
        _stream: codeunit DotNet_Stream;
        _reader: Codeunit DotNet_BinaryReader;
        _token: Codeunit Token;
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

    procedure Token(): Codeunit "Token"
    begin
        exit(_token);
    end;

    procedure NextToken(): Boolean
    var
        LexerErr: Label 'Lexer error: "%1" at position %2 was a complete surprise for me.';
    begin
        case _currChar of
            0:
                if not _token.IsEOF() then
                    exit(EndOfFile());

            10, 11, 13, 32: // '\n', '\t', '\r', ' '
                exit(Skip());

            42: // '*'
                exit(Asterisk());

            48 .. 57, 65 .. 90, 97 .. 122, 95: // '0..'9', 'A'..'Z', 'a'..'z', '_'
                exit(Identifier());

            else
                Error(LexerErr, _currChar, _stream.Position());
        end;
    end;

    local procedure EndOfFile(): Boolean
    begin
        _token.Init("Token Type"::EOF);
        exit(true);
    end;

    local procedure Skip(): Boolean
    begin
        Advance();
        exit(NextToken());
    end;

    local procedure Asterisk(): Boolean
    begin
        _token.Init("Token Type"::ASTERISK);
        Advance();
        exit(true);
    end;

    local procedure Identifier(): Boolean
    var
        buffer: Text;
    begin
        while _currChar in [48 .. 57, 41 .. 90, 97 .. 122] do begin
            buffer += _currChar;
            Advance();
        end;

        case buffer.ToUpper() of
            'SELECT':
                _token.Init("Token Type"::SELECT);
            'FROM':
                _token.Init("Token Type"::FROM);
            else
                _token.Init("Token Type"::IDENTIFIER, buffer);
        end;

        exit(true);
    end;

    local procedure Advance(): Boolean
    begin
        if EOS() then begin
            _currChar := _nextChar;
            _nextChar := 0;
            exit(_currChar > 0);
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