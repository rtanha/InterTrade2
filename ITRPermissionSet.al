permissionset 50000 ITRPermissionSet
{
    Assignable = true;
    // IncludedPermissionSets = SomePermissionSet;
    Permissions =
        table Batch = X,
        tabledata Batch = RIMD,
        table "Business Partner Role" = X,
        tabledata "Business Partner Role" = RIMD,
        table "Business Partner Type" = X,
        tabledata "Business Partner Type" = RIMD,
        table "Customer Item No." = X,
        tabledata "Customer Item No." = RIMD,
        table "Document Text" = X,
        tabledata "Document Text" = RIMD,
        table "Document Type" = X,
        tabledata "Document Type" = RIMD,
        table "Print Document" = X,
        tabledata "Print Document" = RIMD,
        table "Sea Route" = X,
        tabledata "Sea Route" = RIMD,
        page "Batch List (INT)" = X,
        page "Bus. Partner Roles (INT)" = X,
        page "Bus. Patner Type List (INT)" = X,
        page "Customer Item Nos (INT)" = X,
        page "Delete Table Data Card" = X,
        page "Document Text Subform (INT)" = X,
        page "Document Type Card (INT)" = X,
        page "Document Type View (INT)" = X,
        page "Item Led. Entry History (INT)" = X,
        page "Print Document (INT)" = X,
        page "Print Document List (INT)" = X,
        page "Sea Routes (INT)" = X;

}