using { ProjectHUB.Tasks as dbTasks } from '../db/tasks';
using { ProjectHUB.Milestones as dbMilestones } from '../db/milestones';

service TaskManagementService {

    entity Tasks as projection on dbTasks;

    entity Milestones as projection on dbMilestones;

}