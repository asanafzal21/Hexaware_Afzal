BANK BRANCH ACCOUNTS – SET 2

Task-wise files:
Task_1_Normalisation.txt and Task_1_ER_Diagram.png
Task_2_Schema.sql and Task_2_Seed_Data.sql
Task_3_Drop_Truncate_Delete.sql
Task_4_Insert_Update_Delete_Queries.sql
Task_5_Alter_Table.sql

Recommended execution:
1. Task_2_Schema.sql
2. Task_2_Seed_Data.sql
3. Task_3_Drop_Truncate_Delete.sql
4. Task_4_Insert_Update_Delete_Queries.sql
5. Task_5_Alter_Table.sql

Run on MySQL 8.0+. The Task 3 script demonstrates that InnoDB DELETE can be rolled back within a transaction, while TRUNCATE and DROP are DDL operations and cannot be rolled back. Run Task 5 after Task 4 because it renames the relationship_managers table.
