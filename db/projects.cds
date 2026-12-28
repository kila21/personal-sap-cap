namespace ProjectHUB;

using { sap.common.CodeList, managed, Currency } from '@sap/cds/common';

using { ProjectHUB.ProjectAssignments } from './project-assignments';
using { ProjectHUB.Tasks } from './tasks';
using { ProjectHUB.Milestones } from './milestones';

entity Projects : managed {
    key ID:             UUID;

    projectCode:        String(50); // Human readable code. e.g. "PRJ-001"
    name:               String(150);
    description:        LargeString;

    status:             Association to ProjectStatuses;
    priority:           Association to ProjectPriorities;
    category:           Association to ProjectCategories;
    assignments:        Composition of many ProjectAssignments
                            on assignments.project = $self;
    tasks:              Composition of many Tasks
                            on tasks.project = $self;
    milestones:         Composition of many Milestones
                            on milestones.project = $self;

    startDate:          Date;
    endDate:            Date;

    budget:             Decimal(15,2);
    currency:           Currency;

}

entity ProjectStatuses : CodeList {
    key code:           String(20);
    criticality: Integer;
}

entity ProjectPriorities : CodeList{
    key code:           String(20);
    criticality: Integer;
}

entity ProjectCategories : CodeList {
    key code:           String(20);
}

// type ProjectStatus : String enum {
//     planned;
//     active;
//     onHold;
//     completed;
//     cancelled;
// }