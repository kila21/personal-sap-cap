using { ProjectHUB.Projects as dbProjects } from '../db/projects';
using { ProjectHUB.Employees as dbEmployees } from '../db/employees';
using { ProjectHUB.Departments as dbDepartments } from '../db/departments';

service ProjectManagementService {

    entity Projects as projection on dbProjects;

    entity Employees as projection on dbEmployees;

    entity Departments as projection on dbDepartments;

}