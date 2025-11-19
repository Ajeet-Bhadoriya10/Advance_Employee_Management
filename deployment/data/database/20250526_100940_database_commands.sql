CREATE TABLE "myfirstmodule$infoemployee_leaverequest" (
	"myfirstmodule$infoemployeeid" BIGINT NOT NULL,
	"myfirstmodule$leaverequestid" BIGINT NOT NULL,
	PRIMARY KEY("myfirstmodule$infoemployeeid","myfirstmodule$leaverequestid"),
	CONSTRAINT "uniq_myfirstmodule$infoemployee_leaverequest_myfirstmodule$infoemployeeid" UNIQUE ("myfirstmodule$infoemployeeid"));
CREATE INDEX "idx_myfirstmodule$infoemployee_leaverequest_myfirstmodule$leaverequest_myfirstmodule$infoemployee" ON "myfirstmodule$infoemployee_leaverequest" ("myfirstmodule$leaverequestid" ASC,"myfirstmodule$infoemployeeid" ASC);
INSERT INTO "mendixsystem$association" ("id", "association_name", "table_name", "parent_entity_id", "child_entity_id", "parent_column_name", "child_column_name", "index_name") VALUES ('161e721f-485d-4291-ab40-54126faed6ac', 'MyFirstModule.InfoEmployee_LeaveRequest', 'myfirstmodule$infoemployee_leaverequest', '1f61b33d-aef9-4dbd-9486-a5fe317b5241', 'c50f5260-cd88-4a51-b798-afdceb49ec3c', 'myfirstmodule$infoemployeeid', 'myfirstmodule$leaverequestid', 'idx_myfirstmodule$infoemployee_leaverequest_myfirstmodule$leaverequest_myfirstmodule$infoemployee');
INSERT INTO "mendixsystem$unique_constraint" ("name", "table_id", "column_id") VALUES ('uniq_myfirstmodule$infoemployee_leaverequest_myfirstmodule$infoemployeeid', '161e721f-485d-4291-ab40-54126faed6ac', 'e47af61b-3504-3bc0-819d-bce953bf3570');
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250526 10:09:40';
