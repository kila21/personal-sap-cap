namespace ProjectHUB;

using { managed, sap.common.CodeList } from '@sap/cds/common';

using { ProjectHUB.Employees} from './employees';
using { ProjectHUB.Projects} from './projects';
using { ProjectHUB.Milestones} from './milestones';

entity Tasks: managed {
    key ID:                 UUID;
    taskCode:               String(30); // Human-readable code, e.g. TASK-001

    title:                  String(200);
    description:            LargeString;

    project:                Association to Projects;
    assignee:               Association to Employees;
    reporter:               Association to Employees; // who created/reported the task.
    milestone:              Association to Milestones;

    status:                 Association to TaskStatuses;
    priority:               Association to TaskPriorities;
    category:               Association to TaskCategories;
    parentTask:             Association to Tasks;

    plannedStartDate:       Date;
    dueDate:                Date;
    completedAt:            Timestamp;

    estimatedHours:         Decimal(8,2);
    isBlocked:              Boolean default false;
}

entity TaskStatuses : CodeList {
    key code: String(20);
}

entity TaskPriorities : CodeList {
    key code: String(20);
}

entity TaskCategories : CodeList {
    key code: String(20);
}