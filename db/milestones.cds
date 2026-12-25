namespace ProjectHUB;

using { managed, sap.common.CodeList } from '@sap/cds/common';

using { ProjectHUB.Projects } from './projects';

entity Milestones : managed {
    key ID: UUID;

    @mandatory
    milestoneCode: String(30);

    @mandatory
    name: String(150);

    description: LargeString;

    @mandatory
    project: Association to Projects;

    status: Association to MilestoneStatuses;

    plannedDate: Date;
    completedAt: Timestamp;
}

entity MilestoneStatuses : CodeList {
    key code: String(20);
}