page 50100 Select
{
    ApplicationArea = All;
    Caption = 'Select';
    PageType = Card;

    layout
    {
        area(Content)
        {

            field(Input; _input)
            {
                Caption = 'Input';
                // MultiLine = true;
            }
            field(Output; _output)
            {
                Caption = 'Output';
                Editable = false;
                MultiLine = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Execute)
            {
                Caption = 'Execute';
                Image = Start;

                trigger OnAction()
                var
                    Select: Codeunit Select;
                    Count: Integer;
                begin
                    Select.Init(_input);
                    while Select.Read() do
                        Count += 1;

                    _output := Format(Count, 0, 9);
                end;
            }

            action(TestLexer)
            {
                Caption = 'Test Lexer';
                Image = TestFile;

                trigger OnAction()
                var
                    Scanner: Codeunit "Scanner";
                    Token: Codeunit "Token";
                    Stream: InStream;
                    WriteStream: OutStream;
                    TempBlob: Codeunit "Temp Blob";
                begin
                    Clear(_output);

                    TempBlob.CreateOutStream(WriteStream);
                    TempBlob.CreateInStream(Stream);

                    WriteStream.WriteText(_input);

                    Scanner.Init(Stream);
                    while Scanner.NextToken() do
                        _output += Scanner.Token().Repr() + '; ';
                end;
            }
        }
    }

    var
        _input: Text;
        _output: Text;
}
