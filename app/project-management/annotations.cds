using ProjectManagementService as service from '../../srv/project-management-service';
using from '../../db/projects';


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
    
    UI.SelectionFields : [
        name,
        status_code,
        priority_code,
        category_code,
        startDate,
        endDate
    ],

    // for start and end date filter. Pick a date range.
    Capabilities.FilterRestrictions: {
        FilterExpressionRestrictions: [
            {
                Property: startDate,
                AllowedExpressions: 'SingleRange'
            },
            {
                Property: endDate,
                AllowedExpressions: 'SingleRange'
            }
        ]
    }
);

annotate service.Projects with {
    budget @Measures.ISOCurrency: currency_code;

    status @Common.Label: '{i18n>Status}';
    priority @Common.Label: '{i18n>Priority}';
    category @Common.Label: '{i18n>Category}';
    startDate @Common.Label: '{i18n>StartDate}';
    endDate   @Common.Label: '{i18n>EndDate}';
};

// For selection Field value List.
annotate service.Projects with {
    status @(
        Common.Text : status.name,
        Common.Text.@UI.TextArrangement : #TextOnly,

        Common.ValueListWithFixedValues : true,
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ProjectStatuses',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    ValueListProperty : 'name',
                    LocalDataProperty : status.code,
                },
            ],
        },
    );

    priority @(
        Common.Text: priority.name,
        Common.Text.@UI.TextArrangement: #TextOnly,

        Common.ValueListWithFixedValues : true,
        Common.ValueList: {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ProjectPriorities',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    ValueListProperty : 'name',
                    LocalDataProperty : status.code,
                },
            ],
        }
    );

    category @(
        Common.Text: category.name,
        Common.Text.@UI.TextArrangement: #TextOnly,

        Common.ValueListWithFixedValues : true,
        Common.ValueList: {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ProjectCategories',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    ValueListProperty : 'name',
                    LocalDataProperty : status.code,
                },
            ],
        }
    )
};

// for code lists to show name.
annotate service.ProjectStatuses with {
    code @(
        Common.Text: name,
        Common.Text.@UI.TextArrangement: #TextOnly
    );
};

annotate service.ProjectPriorities with {
    code @(
        Common.Text: name,
        Common.Text.@UI.TextArrangement: #TextOnly
    );
};

annotate service.ProjectCategories with {
    code @(
        Common.Text: name,
        Common.Text.@UI.TextArrangement: #TextOnly
    );
};

// Hide fields from the List report Table.
annotate ProjectManagementService.Projects with {
    ID          @UI.Hidden: true;
    createdAt   @UI.Hidden: true;
    createdBy   @UI.Hidden: true;
    modifiedAt  @UI.Hidden: true;
    modifiedBy  @UI.Hidden: true;
};