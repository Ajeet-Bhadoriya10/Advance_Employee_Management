ALTER TABLE "myfirstmodule$attendance" ADD "ishalfday" BOOLEAN NULL;
UPDATE "myfirstmodule$attendance" SET "ishalfday" = true;
ALTER TABLE "myfirstmodule$attendance" ADD "overtime" TIMESTAMP NULL;
ALTER TABLE "myfirstmodule$attendance" ADD "islatecomerc" BOOLEAN NULL;
UPDATE "myfirstmodule$attendance" SET "islatecomerc" = true;
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('5525524c-4fc8-47ba-adc4-2a892dad4ebd', 'b7d25f51-30a5-4017-aa85-765a87455e5a', 'OverTIme', 'overtime', 20, 0, '', false);
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('5c052c11-3d48-408f-b736-e5cdee4130ff', 'b7d25f51-30a5-4017-aa85-765a87455e5a', 'IsLateComerc', 'islatecomerc', 10, 0, 'true', false);
INSERT INTO "mendixsystem$attribute" ("id", "entity_id", "attribute_name", "column_name", "type", "length", "default_value", "is_auto_number") VALUES ('60ac4bf2-715d-412e-a201-c5d475e063db', 'b7d25f51-30a5-4017-aa85-765a87455e5a', 'IsHalfDay', 'ishalfday', 10, 0, 'true', false);
UPDATE "mendixsystem$version" SET "versionnumber" = '4.2', "lastsyncdate" = '20250612 13:53:29';
