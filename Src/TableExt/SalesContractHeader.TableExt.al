tableextension 50028 "Sales Contract Header (INT)" extends "Sales Header"
{
    fields
    {
        field(50020; "Contract Period From (INT)"; Date)
        {
            Caption = 'Delivery Period From'; // DEU: 'Lieferzeitraum von'
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                ValidateContractPeriod();
            end;
        }
        field(50021; "Contract Period To (INT)"; Date)
        {
            Caption = 'Delivery Period To'; // DEU: 'Lieferzeitraum bis'
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                ValidateContractPeriod();
            end;
        }
        field(50022; "Contract Notes (INT)"; Text[2048])
        {
            Caption = 'Additional Agreements'; // DEU: 'Zusätzliche Vereinbarungen'
            DataClassification = CustomerContent;
        }
    }
    var
        InvalidContractPeriodErr: Label 'The delivery period end date must not be before its start date.', Comment = 'DEU = "Das Enddatum des Lieferzeitraums darf nicht vor dem Anfangsdatum liegen."';

    local procedure ValidateContractPeriod()
    begin
        if (Rec."Contract Period From (INT)" <> 0D) and (Rec."Contract Period To (INT)" <> 0D) then
            if Rec."Contract Period To (INT)" < Rec."Contract Period From (INT)" then
                Error(InvalidContractPeriodErr);
    end;
}
