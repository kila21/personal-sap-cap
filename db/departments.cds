namespace ProjectHUB;

using { managed } from '@sap/cds/common';
using { ProjectHUB.Employees } from './employees';

@assert.unique.code: [code]
entity Departments : managed {
    key ID:             UUID;

    @mandatory
    name:               String(100);
    @mandatory
    code:               String(50);
    description:        LargeString;

    parentDepartment:   Association to Departments;
    head:               Association to Employees;

    isActive:           Boolean default true;
}