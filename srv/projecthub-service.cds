using { ProjectHUB.Projects as dbProjects } from '../db/projects';
using { ProjectHUB.Departments as dbDepartments } from '../db/departments';
using { ProjectHUB.Employees as dbEmployees } from '../db/employees';
using { ProjectHUB.ProjectAssignments as dbProjectAssignments } from '../db/project-assignments';
using { ProjectHUB.Tasks as dbTasks } from '../db/tasks';
using { ProjectHUB.Milestones as dbMilestones } from '../db/milestones';

using { ProjectHUB.ProjectStatuses as dbProjectStatuses } from '../db/projects';
using { ProjectHUB.ProjectPriorities as dbProjectPriorities } from '../db/projects';
using { ProjectHUB.ProjectCategories as dbProjectCategories } from '../db/projects';

using { ProjectHUB.EmploymentStatuses as dbEmploymentStatuses } from '../db/employees';

using { ProjectHUB.TaskStatuses as dbTaskStatuses } from '../db/tasks';
using { ProjectHUB.TaskPriorities as dbTaskPriorities } from '../db/tasks';
using { ProjectHUB.TaskCategories as dbTaskCategories } from '../db/tasks';

using { ProjectHUB.MilestoneStatuses as dbMilestoneStatuses } from '../db/milestones';

service ProjectHubService {

    entity Projects as projection on dbProjects;
    entity Departments as projection on dbDepartments;
    entity Employees as projection on dbEmployees;
    entity ProjectAssignments as projection on dbProjectAssignments;
    entity Tasks as projection on dbTasks;
    entity Milestones as projection on dbMilestones;

    entity ProjectStatuses as projection on dbProjectStatuses;
    entity ProjectPriorities as projection on dbProjectPriorities;
    entity ProjectCategories as projection on dbProjectCategories;

    entity EmploymentStatuses as projection on dbEmploymentStatuses;

    entity TaskStatuses as projection on dbTaskStatuses;
    entity TaskPriorities as projection on dbTaskPriorities;
    entity TaskCategories as projection on dbTaskCategories;

    entity MilestoneStatuses as projection on dbMilestoneStatuses;
}