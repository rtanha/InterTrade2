pageextension 50028 "Sales Contract Card (INT)" extends "Blanket Sales Order"
{
    layout
    {
        addlast(Content)
        {
            group(SalesContract)
            {
                Caption = 'Sales Contract'; // DEU: 'Rahmenverkaufsauftrag'
                field(ContractDeliveryPlace; Rec."Shipment Method City (INT)")
                {
                    ApplicationArea = All;
                    Caption = 'Delivery Place'; // DEU: 'Lieferort'
                    ToolTip = 'Specifies the agreed delivery place printed next to the delivery conditions.';
                }
                field(ContractPeriodFrom; Rec."Contract Period From (INT)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the first date of the agreed delivery period.';
                }
                field(ContractPeriodTo; Rec."Contract Period To (INT)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the last date of the agreed delivery period.';
                }
                field(ContractNotes; Rec."Contract Notes (INT)")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ColumnSpan = 2;
                    Width = 100;
                    ToolTip = 'Specifies additional agreements to print on this sales contract.';
                }
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            action(PrintSalesContract)
            {
                ApplicationArea = All;
                Caption = 'Sales Contract'; // DEU: 'Rahmenverkaufsauftrag'
                ToolTip = 'Prints the sales contract with the attached Conditions of Sale and Delivery.';
                Image = Print;
                Ellipsis = true;
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    CurrPage.SaveRecord();
                    SalesHeader.Get(Rec."Document Type", Rec."No.");
                    SalesHeader.SetRecFilter();
                    Report.RunModal(Report::"Blanket Sales Order (INT)", true, false, SalesHeader);
                end;
            }
        }
    }
}
