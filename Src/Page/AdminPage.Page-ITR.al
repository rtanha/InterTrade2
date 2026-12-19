page 50100 "Delete Table Data Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Datensätze löschen';

    layout
    {
        area(content)
        {
            group(Einstellungen)
            {
                Caption = 'Tabellenauswahl';

                field(TableID; TableID)
                {
                    ApplicationArea = All;
                    Caption = 'Tabellen-ID';
                    ToolTip = 'Geben Sie die Nummer der Tabelle ein (z. B. 18 für Customer, 27 für Item).';
                    TableRelation = "AllObjWithCaption"."Object ID" WHERE("Object Type" = CONST(Table));
                    trigger OnValidate()
                    begin
                        UpdateTableName();
                        // Reset View/Filter when TableID changes
                        TableFilterView := '';
                    end;
                }
                field(TableName; TableName)
                {
                    ApplicationArea = All;
                    Caption = 'Tabellenname';
                    Editable = false;
                    ToolTip = 'Zeigt den Namen der gewählten Tabelle an.';
                }
                field(TableFilterView; TableFilterView)
                {
                    ApplicationArea = All;
                    Caption = 'Gesetzter Filter';
                    Editable = false;
                    MultiLine = true;
                    ToolTip = 'Zeigt den aktuell über den Filter-Button gesetzten Filter an.';
                    AssistEdit = true;
                    trigger OnAssistEdit()
                    begin
                        OpenFilterDialog();
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SetFilter)
            {
                ApplicationArea = All;
                Caption = 'Filter setzen';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Öffnet den nativen BC-Filterdialog für die gewählte Tabelle.';

                trigger OnAction()
                begin
                    OpenFilterDialog();
                end;
            }
            action(DeleteRecords)
            {
                ApplicationArea = All;
                Caption = 'Datensätze löschen';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Zählt die gefilterten Datensätze und fragt vor dem Löschen nach Bestätigung.';

                trigger OnAction()
                begin
                    ExecuteDeletion();
                end;
            }
        }
    }

    var
        TableID: Integer;
        TableName: Text[250];
        TableFilterView: Text;

    local procedure UpdateTableName()
    var
        AllObjWithCaption: Record "AllObjWithCaption";
    begin
        if TableID = 0 then begin
            TableName := '';
            exit;
        end;

        AllObjWithCaption.SetRange("Object Type", AllObjWithCaption."Object Type"::Table);
        AllObjWithCaption.SetRange("Object ID", TableID);
        if AllObjWithCaption.FindFirst() then
            TableName := AllObjWithCaption."Object Caption"
        else
            TableName := 'Unbekannte Tabelle';
    end;

    local procedure OpenFilterDialog()
    var
        FilterPageBuilder: FilterPageBuilder;
        RecRef: RecordRef;
        NoTableIDErr: Label 'Bitte wählen Sie zuerst eine gültige Tabellen-ID aus.';
    begin
        if TableID = 0 then
            Error(NoTableIDErr);

        // FilterPageBuilder initialisieren
        FilterPageBuilder.AddTable(TableName, TableID);

        // Falls bereits Filter gesetzt wurden, diese wieder im Dialog laden
        if TableFilterView <> '' then
            FilterPageBuilder.SetView(TableName, TableFilterView);

        // Dialog anzeigen
        if FilterPageBuilder.RunModal() then
            // Gewählten Filter als View-Text speichern
            TableFilterView := FilterPageBuilder.GetView(TableName);
    end;

    local procedure ExecuteDeletion()
    var
        RecRef: RecordRef;
        RecordCount: Integer;
        ConfirmMsg: Label 'Es wurden %1 Datensätze in der Tabelle "%2" (%3) gefunden.\\Filter: %4\\Möchten Sie diese Datensätze WIRKLICH unwiderruflich löschen?', Comment = '%1 = Anzahl, %2 = Tabellenname, %3 = Tabellen-ID, %4 = Filter';
        SuccessMsg: Label 'Es wurden %1 Datensätze erfolgreich gelöscht.', Comment = '%1 = Anzahl';
        NothingToDeleteErr: Label 'Es wurden keine Datensätze zum Löschen gefunden.';
        NoTableIDErr: Label 'Bitte geben Sie eine gültige Tabellen-ID ein.';
    begin
        if TableID = 0 then
            Error(NoTableIDErr);

        RecRef.Open(TableID);
        IF TableFilterView = '' then
            exit;
        // Den im Filterdialog erzeugten View auf die RecordRef anwenden
        if TableFilterView <> '' then
            RecRef.SetView(TableFilterView);

        RecordCount := RecRef.Count();

        if RecordCount = 0 then begin
            RecRef.Close();
            Message(NothingToDeleteErr);
            exit;
        end;

        // Sicherheitsabfrage vor dem Löschen
        if Confirm(ConfirmMsg, false, RecordCount, TableName, TableID, RecRef.GetFilters()) then begin
            RecRef.DeleteAll(true);
            RecRef.Close();

            Message(SuccessMsg, RecordCount);
            // TableFilterView := ''; // Filter nach Erfolg zurücksetzen
        end else
            RecRef.Close();
    end;
}