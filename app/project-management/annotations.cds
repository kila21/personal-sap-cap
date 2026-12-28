using ProjectManagementService as service from '../../srv/project-management-service';

annotate service.Projects with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>ProjectCode}',
            Value : projectCode,
            ![@UI.Importance]: #High,
            @HTML5.CssDefaults: { width: '10%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>ProjectName}',
            Value : name,
            ![@UI.Importance]: #High,
            @HTML5.CssDefaults: { width: '20%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Status}',
            Value : status_code,
            Criticality : status.criticality,
            CriticalityRepresentation: #WithoutIcon,
            ![@UI.Importance]: #High,
            @HTML5.CssDefaults: { width: '12%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Priority}',
            Value : priority_code,
            Criticality : priority.criticality,
            CriticalityRepresentation: #WithoutIcon,
            ![@UI.Importance]: #Medium,
            @HTML5.CssDefaults: { width: '10%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Category}',
            Value : category_code,
            @HTML5.CssDefaults: { width: '12%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>StartDate}',
            Value : startDate,
            ![@UI.Importance]: #Medium,
            @HTML5.CssDefaults: { width: '11%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>EndDate}',
            Value : endDate,
            @HTML5.CssDefaults: { width: '11%' }
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Budget}',
            Value : budget,
            ![@UI.Importance]: #High,
            @HTML5.CssDefaults: { width: '14%' }
        },
    ],
);

annotate ProjectManagementService.Projects with {
    budget @Measures.ISOCurrency: currency_code;
};

// Hide fields from the List report Table.
annotate ProjectManagementService.Projects with {
    ID          @UI.Hidden: true;
    createdAt   @UI.Hidden: true;
    createdBy   @UI.Hidden: true;
    modifiedAt  @UI.Hidden: true;
    modifiedBy  @UI.Hidden: true;
};