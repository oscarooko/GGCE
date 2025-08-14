
select table_schema, table_name, column_name
from INFORMATION_SCHEMA.COLUMNS 
WHERE COLUMN_NAME like '%latit%' or COLUMN_NAME like '%long%' or COLUMN_NAME like'%alti%'

