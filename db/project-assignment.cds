namespace ProjectHUB;

using { managed } from '@sap/cds/common';

using { ProjectHUB.Employees} from './employees';
using { ProjectHUB.Projects} from './projects';

entity ProjectAssignments: managed {
    key ID:                 UUID;

    project:                Association to Projects;
    employee:               Association to Employees;

    role:                   String(100);

    startDate:              Date;
    endDate:                Date;

    allocationPercentage:   Decimal(5,2);
    isActive:               Boolean default true;
}