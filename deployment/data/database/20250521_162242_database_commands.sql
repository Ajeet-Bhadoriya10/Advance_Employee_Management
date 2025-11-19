ALTER TABLE "myfirstmodule$leaverequest_infoemployee" DROP CONSTRAINT "uniq_myfirstmodule$leaverequest_infoemployee_myfirstmodule$leaverequestid";
DROP INDEX "idx_myfirstmodule$leaverequest_infoemployee_myfirstmodule$infoemployee_myfirstmodule$leaverequest";
ALTER TABLE "myfirstmodule$leaverequest_infoemployee" RENAME TO "aa74b3ca7bc147b7992603b8a7c3b058";
ALTER TABLE "myfirstmodule$leaverequest_user" DROP CONSTRAINT "uniq_myfirstmodule$leaverequest_user_myfirstmodule$leaverequestid";
DROP INDEX "idx_myfirstmodule$leaverequest_user_system$user_myfirstmodule$leaverequest";
ALTER TABLE "myfirstmodule$leaverequest_user" RENAME TO "5cad03b9adad4e6b9ef27ac726ee0c43";
DELETE FROM "mendixsystem$association"  WHERE "id" = '4c4d499f-81b5-4834-8637-dd6da0ff7003';
DELETE FROM "mendixsystem$unique_constraint"  WHERE "name" = 'uniq_myfirstmodule$leaverequest_infoemployee_myfirstmodule$leaverequestid' AND "column_id" = '5158e625-cb10-3588-b43f-790908f61d1b';
DELETE FROM "mendixsystem$association"  WHERE "id" = 'f4d5b2f3-fdc0-4843-b8de-f1031489c0ed';
DELETE FROM "mendixsystem$unique_constraint"  WHERE "name" = 'uniq_myfirstmodule$leaverequest_user_myfirstmodule$leaverequestid' AND "column_id" = '27339eee-2f76-3f94-b76d-a64d4469f75d';
CREATE TABLE "myfirstmodule$leaverequest_user" (
	"myfirstmodule$leaverequestid" BIGINT NOT NULL,
	"system$userid" BIGINT NOT NULL,
	PRIMARY KEY("myfirstmodule$leaverequestid","system$userid"),
	CONSTRAINT "uniq_myfirstmodule$leaverequest_user_myfirstmodule$leaverequestid" UNIQUE ("myfirstmodule$leaverequestid"));
CREATE INDEX "idx_myfirstmodule$leaverequest_user_system$user_myfirstmodule$leaverequest" ON "myfirstmodule$leaverequest_user" ("system$userid" ASC,"myfirstmodule$leaverequestid" ASC);
INSERT INTO "mendixsystem$association" ("id", "association_name", "table_name", "parent_entity_id", "child_entity_id", "parent_column_name", "child_column_name", "index_name") VALUES ('70cb4f87-bc86-453a-8044-5d007ff7ed66', 'MyFirstModule.LeaveRequest_User', 'myfirstmodule$leaverequest_user', 'c50f5260-cd88-4a51-b798-afdceb49ec3c', '282e2e60-88a5-469d-84a5-ba8d9151644f', 'myfirstmodule$leaverequestid', 'system$userid', 'idx_myfirstmodule$leaverequest_user_system$user_myfirstmodule$leaverequest');
INSERT INTO "mendixsystem$unique_constraint" ("name", "table_id", "column_id") VALUES ('uniq_myfirstmodule$leaverequest_user_myfirstmodule$leaverequestid', '70cb4f87-bc86-453a-8044-5d007ff7ed66', '8cf389b9-bbb2-3f6d-adb2-3d03959d6df6');
CREATE TABLE "myfirstmodule$leaverequest_infoemployee" (
	"myfirstmodule$leaverequestid" BIGINT NOT NULL,
	"myfirstmodule$infoemployeeid" BIGINT NOT NULL,
	PRIMARY KEY("myfirstmodule$leaverequestid","myfirstmodule$infoemployeeid"),
	CONSTRAINT "uniq_myfirstmodule$leaverequest_infoemployee_myfirstmodule$leaverequestid" UNIQUE ("myfirstmodule$leaverequestid"));
CREATE INDEX "idx_myfirstmodule$leaverequest_infoemployee_myfirstmodule$infoemployee_myfirstmodule$leaverequest" ON "myfirstmodule$leaverequest_infoemployee" ("myfirstmodule$infoemployeeid" ASC,"myfirstmodule$leaverequestid" ASC);
INSERT INTO "mendixsystem$association" ("id", "association_name", "table_name", "parent_entity_id", "child_entity_id", "parent_column_name", "child_column_name", "index_name") VALUES ('a8e9ce55-a4be-48c6-ad57-cb8ac226665b', 'MyFirstModule.LeaveRequest_InfoEmployee', 'myfirstmodule$leaverequest_infoemployee', 'c50f5260-cd88-4a51-b798-afdceb49ec3c', '1f61b33d-aef9-4dbd-9486-a5fe317b5241', 'myfirstmodule$leaverequestid', 'myfirstmodule$infoemployeeid', 'idx_myfirstmodule$leaverequest_infoemployee_myfirstmodule$infoemployee_myfirstmodule$leaverequest');
INSERT INTO "mendixsystem$unique_constraint" ("name", "table_id", "column_id") VALUES ('uniq_myfirstmodule$leaverequest_infoemployee_myfirstmodule$leaverequestid', 'a8e9ce55-a4be-48c6-ad57-cb8ac226665b', 'c3e33c7d-8fe2-3084-9eff-f7ceb64c8c89');
DROP TABLE "aa74b3ca7bc147b7992603b8a7c3b058";
DROP TABLE "5cad03b9adad4e6b9ef27ac726ee0c43";
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250521 16:22:42';
