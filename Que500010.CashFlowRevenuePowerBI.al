namespace GreenBuild.GreenBuild;
using Microsoft.Projects.Project.Job;

query 50010 "CashFlow Revenue PowerBI"
{
    Caption = 'CashFlow Revenue PowerBI';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'CashFlowRevenue';
    EntitySetName = 'CashFlowRevenue';
    QueryType = API;

    elements
    {
        dataitem(PropertyDataitem; Property)
        {

            column(Code; Code)
            { }
            column(PropertyName; Property) { }

            dataitem(PaymentScheduleTable; "Payment Schedule Table")
            {
                DataItemLink = property = propertydataitem.Code;
                column(JobNo; "Job No.") { }
                column(UnitNo; "unit no.") { }
                column(DueDate; "Due Date") { }
                column(planYear; "Due Date") { Method = Year; }
                column(planMonth; "Due Date") { Method = Month; }
                column(Amount; Amount) { }
                column(ActualPaid; "Actual paid") { }
                column(Sales_Invoice_No_; "Sales Invoice No.") { }
                column(Property; Property) { }

            }

        }
    }

    trigger OnBeforeOpen()
    begin
        InitializeMonthNames();

    end;

    procedure InitializeMonthNames()
    begin
        MonthNames[1] := 'January';
        MonthNames[2] := 'February';
        MonthNames[3] := 'March';
        MonthNames[4] := 'April';
        MonthNames[5] := 'May';
        MonthNames[6] := 'June';
        MonthNames[7] := 'July';
        MonthNames[8] := 'August';
        MonthNames[9] := 'September';
        MonthNames[10] := 'October';
        MonthNames[11] := 'November';
        MonthNames[12] := 'December';
    end;



    // local procedure GetCategory(Description: Text[100]): Text[30]
    // begin
    //     case true of
    //         Description.Contains('Land'):
    //             exit('Land');
    //         Description.Contains('Earth'):
    //             exit('Materials'); // Or 'Contractors' if labor-heavy
    //         Description.Contains('External Civil'), Description.Contains('Concrete'),
    //         Description.Contains('Finishing'), Description.Contains('Electro'),
    //         Description.Contains('Landscaping'):
    //             exit('Contractors');
    //         Description.Contains('Design'), Description.Contains('Legal'):
    //             exit('Approvals');
    //         Description.Contains('Infra'):
    //             exit('Materials');
    //         else
    //             exit('Other');
    //     end;
    // end;

    var
        MonthNames: array[12] of Text[20];
}
query 50011 "Budget and Cost PowerBI"
{
    Caption = 'Budget and Cost PowerBI';
    APIGroup = 'API';
    APIPublisher = 'Janardhan';
    APIVersion = 'v2.0';
    EntityName = 'BudgetandCost';
    EntitySetName = 'BudgetandCost';
    QueryType = API;
    elements
    {
        dataitem(JobTask; "Job Task")
        {
            // DataItemLink = "Job No." = PaymentScheduleTable."Job No.";
            column(Job; "Job No.") { }
            column(StartDate; "Start Date") { }
            column(TaskDescription; Description) { }
            column(Actual; "Usage (Total Cost)") { }
            column(CostMonth; "Start Date") { Method = Month; }
            column(Budget; "Schedule (Total Cost)") { }
            column(PropertyCode; "Global Dimension 1 Code") { }
            column(UnitCode; "Global Dimension 2 Code") { }
            column(Property; Property) { }
            // column(Category; GetCategory(Description)) {}

        }
    }
}

