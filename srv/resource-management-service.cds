using { ProjectHUB.Employees as dbEmployees } from '../db/employees';
using { ProjectHUB.Departments as dbDepartments } from '../db/departments';
using { ProjectHUB.ProjectAssignments as dbProjectAssignments } from '../db/project-assignments';

service ResourceManagementService {

    entity Employees as projection on dbEmployees;

    entity Departments as projection on dbDepartments;

    entity ProjectAssignments as projection on dbProjectAssignments;

}