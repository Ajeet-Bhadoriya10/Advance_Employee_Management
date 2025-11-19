ALTER SEQUENCE "myfirstmodule$leaverequest_leavereuestid_mxseq" RESTART WITH 17001;
UPDATE "mendixsystem$sequence" SET "current_value" = 17000 WHERE "attribute_id" = '10b25f5c-78c0-49d1-abfb-b7746231662c';
UPDATE "mendixsystem$sequence" SET "name" = 'myfirstmodule$leaverequest_leavereuestid_mxseq', "start_value" = 17001 WHERE "attribute_id" = '10b25f5c-78c0-49d1-abfb-b7746231662c';
UPDATE "mendixsystem$attribute" SET "entity_id" = 'c50f5260-cd88-4a51-b798-afdceb49ec3c', "attribute_name" = 'LeaveReuestID', "column_name" = 'leavereuestid', "type" = 0, "length" = 0, "default_value" = '17001', "is_auto_number" = true WHERE "id" = '10b25f5c-78c0-49d1-abfb-b7746231662c';
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250526 13:57:45';
