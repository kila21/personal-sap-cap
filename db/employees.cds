namespace ProjectHUB;

using { sap.common.CodeList, managed } from '@sap/cds/common';

using { ProjectHUB.Departments } from './departments';
using { ProjectHUB.Tasks } from './tasks';
using { ProjectHUB.ProjectAssignments } from './project-assignments';

entity Employees: managed {
    key ID:            UUID;

    employeeCode:           String(30); // Human readable code. e.g. 'EMP-001'
    firstName:              String(100);
    lastName:               String(150);
    email:                  String(255);
    phone:                  String(50);

    department:             Association to Departments;
    manager:                Association to Employees;
    position:               String(100);

    hireDate:               Date;
    assignments:            Association to many ProjectAssignments
                                on assignments.employee = $self;
    assignedTasks:          Association to many Tasks
                                on assignedTasks.assignee = $self;

    employmentStatus:       Association to EmploymentStatuses;
}

entity EmploymentStatuses: CodeList {
    key code:               String(20);
}