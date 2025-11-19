ALTER TABLE "myfirstmodule$leaverequest_user" DROP CONSTRAINT "uniq_myfirstmodule$leaverequest_user_myfirstmodule$leaverequestid";
DELETE FROM "mendixsystem$unique_constraint"  WHERE "name" = 'uniq_myfirstmodule$leaverequest_user_myfirstmodule$leaverequestid' AND "column_id" = '8cf389b9-bbb2-3f6d-adb2-3d03959d6df6';
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250526 13:18:42';
