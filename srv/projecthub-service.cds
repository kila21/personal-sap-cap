using { ProjectHUB.Projects as dbProjects } from '../db/projects';
using { ProjectHUB.Departments as dbDepartments } from '../db/departments';
using { ProjectHUB.Employees as dbEmployees } from '../db/employees';
using { ProjectHUB.ProjectAssignments as dbProjectAssignments } from '../db/project-assignments';
using { ProjectHUB.Tasks as dbTasks } from '../db/tasks';
using { ProjectHUB.Milestones as dbMilestones } from '../db/milestones';

service ProjectHubService {

    entity Projects as projection on dbProjects;
    entity Departments as projection on dbDepartments;
    entity Employees as projection on dbEmployees;
    entity ProjectAssignments as projection on dbProjectAssignments;
    entity Tasks as projection on dbTasks;
    entity Milestones as projection on dbMilestones;

}