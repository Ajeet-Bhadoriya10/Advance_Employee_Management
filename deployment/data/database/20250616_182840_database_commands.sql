ALTER TABLE "myfirstmodule$attendance" ADD "totalworkingduration" DECIMAL(28, 8) NULL;
UPDATE "myfirstmodule$attendance" SET "totalworkingduration" = 0;
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('00804904-33b7-470f-874c-195c4e718b9f', 'b7d25f51-30a5-4017-aa85-765a87455e5a', 'TotalWorkingDuration', 'totalworkingduration', 5, 0, '0', false);
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250616 18:28:40';
