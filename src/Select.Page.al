page 50100 Select
{
    ApplicationArea = All;
    Caption = 'Select';
    PageType = Card;

    layout
    {
        area(Content)
        {

            field(Input; Input)
            {
                Caption = 'Input';
                MultiLine = true;
            }
            field(Output; Output)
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
                    Select.Init(Input);
                    while Select.Read() do
                        Count += 1;

                    Output := Format(Count, 0, 9);
                end;
            }
        }
    }

    var
        Input, Output : Text;
}
