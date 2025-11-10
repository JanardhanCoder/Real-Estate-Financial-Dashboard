namespace BaronConstruction.BaronConstruction;

page 50021 "Cash Flow Forecast API"
{
    APIGroup = 'API';
    APIPublisher = 'Kranthi';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'cashFlowForecastAPI';
    DelayedInsert = true;
    EntityName = 'CashFlowForecastAPI';
    EntitySetName = 'CashFlowForecastAPI';
    PageType = API;
    SourceTable = "Cash Flow Forecast New";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(jobNo; Rec."Job No.")
                {
                    Caption = 'Job No.';
                }
                field(property; Rec.Property)
                {
                    Caption = 'Property';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(startDate; Rec."Start Date")
                {
                    Caption = 'Start Date';
                }
                field(endDate; Rec."End Date")
                {
                    Caption = 'End Date';
                }
                field(inflow; Rec.Inflow)
                {
                    Caption = 'Inflow';
                }
                field(outflow; Rec.Outflow)
                {
                    Caption = 'Outflow';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        myInt: Integer;
    begin
        Rec.UpdateAmounts();
    end;
}
