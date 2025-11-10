namespace GreenBuild.GreenBuild;

using Microsoft.Sales.Receivables;

query 50020 "Customer Aging PowerBI"
{
    Caption = 'Customer Aging PowerBI';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'CustomerAgingBIDashboard';
    EntitySetName = 'CustomerAgingBIDashboard';
    QueryType = API;

    elements
    {
        dataitem(CustLedger; "Cust. Ledger Entry")
        {
            DataItemTableFilter = Open = const(true);

            column(CustomerNo; "Customer No.") { }
            column(CustomerName; "Customer Name") { }
            column(CustDueDate; "Due Date") { }
            column(DocumentNo; "Document No.") { }
            column(RemainingAmt; "Remaining Amt. (LCY)") { }
            column(CurrencyCode; "Currency Code") { }

            // Optional dimensions
            column(PropertyCode; "Global Dimension 1 Code") { }
            column(UnitCode; "Global Dimension 2 Code") { }
            column(ProjectCode; "Shortcut Dimension 3 Code") { }
            column(AgentCode; "Shortcut Dimension 4 Code") { }
        }
    }
}
