CREATE TABLE "myfirstmodule$checkattendance" (
	"id" BIGINT NOT NULL,
	"fromdate" TIMESTAMP NULL,
	"todate" TIMESTAMP NULL,
	"attendancetype" VARCHAR_IGNORECASE(7) NULL,
	PRIMARY KEY("id"));
INSERT INTO "mendixsystem$entity" ("id", "entity_name", "table_name", "remote", "remote_primary_key") VALUES ('d2adf312-b1d7-41d0-b2ff-b1a211075d47', 'MyFirstModule.CheckAttendance', 'myfirstmodule$checkattendance', false, false);
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('780993aa-3efb-40d3-a38c-7dead5ab72cb', 'd2adf312-b1d7-41d0-b2ff-b1a211075d47', 'FromDate', 'fromdate', 20, 0, '', false);
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('84605943-46b3-49aa-bfb8-42646b1b7369', 'd2adf312-b1d7-41d0-b2ff-b1a211075d47', 'ToDate', 'todate', 20, 0, '', false);
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('9cf02cfa-1de2-464e-98a1-cc1298c8c63f', 'd2adf312-b1d7-41d0-b2ff-b1a211075d47', 'AttendanceType', 'attendancetype', 40, 7, '', false);
CREATE TABLE "myfirstmodule$checkattendance_attendance" (
	"myfirstmodule$checkattendanceid" BIGINT NOT NULL,
	"myfirstmodule$attendanceid" BIGINT NOT NULL,
	PRIMARY KEY("myfirstmodule$checkattendanceid","myfirstmodule$attendanceid"),
	CONSTRAINT "uniq_myfirstmodule$checkattendance_attendance_myfirstmodule$checkattendanceid" UNIQUE ("myfirstmodule$checkattendanceid"));
CREATE INDEX "idx_myfirstmodule$checkattendance_attendance_myfirstmodule$attendance_myfirstmodule$checkattendance" ON "myfirstmodule$checkattendance_attendance" ("myfirstmodule$attendanceid" ASC,"myfirstmodule$checkattendanceid" ASC);
INSERT INTO "mendixsystem$association" ("id", "association_name", "table_name", "parent_entity_id", "child_entity_id", "parent_column_name", "child_column_name", "index_name") VALUES ('aa9c552b-6132-43f4-be68-6e6fdf5bdd88', 'MyFirstModule.CheckAttendance_Attendance', 'myfirstmodule$checkattendance_attendance', 'd2adf312-b1d7-41d0-b2ff-b1a211075d47', 'b7d25f51-30a5-4017-aa85-765a87455e5a', 'myfirstmodule$checkattendanceid', 'myfirstmodule$attendanceid', 'idx_myfirstmodule$checkattendance_attendance_myfirstmodule$attendance_myfirstmodule$checkattendance');
INSERT INTO "mendixsystem$unique_constraint" ("name", "table_id", "column_id") VALUES ('uniq_myfirstmodule$checkattendance_attendance_myfirstmodule$checkattendanceid', 'aa9c552b-6132-43f4-be68-6e6fdf5bdd88', 'b8eb434f-cb44-3a7e-a8a6-30c3630018c0');
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250619 02:10:04';
