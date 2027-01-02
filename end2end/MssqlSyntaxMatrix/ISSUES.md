# SQL Server support: what is missing upstream

Each item below is open upstream; the table links the sqlc issue. sqlc doesn't accept pull requests, so the patches in
[scripts/sqlc-patches](../../scripts/sqlc-patches) are offered through those issues.

Issues derived from the [syntax matrix](REPORT.md) (sqlc `v1.32.0` and teesql `v1.2.0`, with SQL Server
2022 as the reference). Each one names the component, links the matrix cases that reproduce it and says what SQL
Server answers. The four parser issues reported against teesql `v1.1.0` are tracked separately below.

| # | Component | Issue | Cases | Upstream |
|---|-----------|-------|-------|----------|
| P1 | sqlc (preprocess, compiler) | mssql macros, `sqlc.embed` on the core path, `TRUNCATE`, case-insensitive `@name` | patches in [scripts/sqlc-patches](../../scripts/sqlc-patches) | [#4839](https://github.com/sqlc-dev/sqlc/issues/4839), [#4840](https://github.com/sqlc-dev/sqlc/issues/4840) |
| S1 | sqlc (engine/mssql) | statements the converter does not know are silently dropped; multi-statement queries | 10 | [#4841](https://github.com/sqlc-dev/sqlc/issues/4841) |
| S2 | sqlc (engine/mssql, analyzer) | FROM items: APPLY, table-valued functions, `VALUES`, `PIVOT`, TVPs | 10 | [#4842](https://github.com/sqlc-dev/sqlc/issues/4842) |
| S3 | sqlc (analyzer) | date functions generate, but parameter and result types are missing | 1 | [#4847](https://github.com/sqlc-dev/sqlc/issues/4847) |
| S4 | sqlc (engine/mssql, catalog) | DDL: views, synonyms, computed columns, alias types, `sp_rename`, `dbo` schema | 5 | [#4843](https://github.com/sqlc-dev/sqlc/issues/4843) |
| S5 | sqlc (core analyzer, mssql dialect) | functions and expressions without a result type; `N''` and arithmetic types | 22 | [#4844](https://github.com/sqlc-dev/sqlc/issues/4844) |
| S6 | sqlc (core analyzer) | outer joins and `ROLLUP`/`CUBE` columns reported NOT NULL | 2 | [#4845](https://github.com/sqlc-dev/sqlc/issues/4845) |
| S7 | sqlc (core analyzer) | parameters missing or untyped in some positions | 9 | [#4846](https://github.com/sqlc-dev/sqlc/issues/4846) |
| S8 | sqlc (core analyzer) | result shape of `FOR JSON` / `FOR XML` and multi-statement `:execlastid` | 3 | [#4848](https://github.com/sqlc-dev/sqlc/issues/4848) |
| S9 | sqlc (engine/mssql) | statements must end with `;` (optional in T-SQL) | 1 | [#4849](https://github.com/sqlc-dev/sqlc/issues/4849) |
| S10 | sqlc (engine/mssql) | identifiers are lowercased (`[Author Id]` -> `author id`) | 1 | [#4850](https://github.com/sqlc-dev/sqlc/issues/4850) |
| S11 | sqlc (engine/mssql) | recursive CTEs | 1 | [#4851](https://github.com/sqlc-dev/sqlc/issues/4851) |

---

## P1. Upstream the patches this plugin depends on (sqlc)
The three commits in [scripts/sqlc-patches](../../scripts/sqlc-patches), each a candidate PR with sqlc endtoend tests:
1. mssql dialect for `internal/sql/preprocess` (`sqlc.arg/narg/slice/embed` -> `@name`, `/*SLICE:x*/@x`, `t.*`),
   and `sqlc.embed` in `parseQueryCore` (affects every engine on the core analysis path). Cases: `macros/*`.
2. `TRUNCATE TABLE` is dropped. Case: `delete/truncate`.
3. `@Name` / `@name` are one parameter in SQL Server. Case: `select/repeated_parameter`.

## S1. Unknown statements are silently dropped; multi-statement queries (sqlc)
`internal/engine/mssql/parse.go` skips any statement that converts to `ast.TODO`. With one statement the query file
fails with `no queries contained in paths`; with more, the query silently loses statements. Common T-SQL that
hits it: `SET NOCOUNT ON;` before a query, `DECLARE`, `SET IDENTITY_INSERT`, `EXEC proc`, `MERGE`,
`BEGIN TRAN ... COMMIT`, `TRY ... CATCH`, `IF @@ROWCOUNT = 0 INSERT ...`.
- Expected: an error for an annotated query sqlc cannot handle, and support for `MERGE` (with `OUTPUT`), `EXEC`
  (result set unknown, so `:exec`/`:execrows` at least) and multi-statement queries whose last statement produces
  the result (`SET NOCOUNT ON; SELECT ...`, `INSERT ...; SELECT SCOPE_IDENTITY()`).
- Cases: [batch/set_nocount_on](cases/batch/set_nocount_on.sql), [batch/declare_variables](cases/batch/declare_variables.sql),
  [batch/transaction_in_query](cases/batch/transaction_in_query.sql), [batch/try_catch_throw](cases/batch/try_catch_throw.sql),
  [insert/identity_insert](cases/insert/identity_insert.sql), [insert/output_into_table_variable](cases/insert/output_into_table_variable.sql),
  [merge/merge_delete](cases/merge/merge_delete.sql), [merge/merge_upsert](cases/merge/merge_upsert.sql), [merge/upsert_without_merge](cases/merge/upsert_without_merge.sql),
  [programmability/exec_procedure](cases/programmability/exec_procedure.sql)

## S2. FROM items the converter does not support (sqlc)
`scope: unsupported FROM item *ast.TODO` for `CROSS APPLY` / `OUTER APPLY`, table-valued functions (user-defined,
`OPENJSON ... WITH (...)`, `STRING_SPLIT`, `GENERATE_SERIES`), `VALUES` as a derived table, `PIVOT` / `UNPIVOT`,
and table-valued parameters (`JOIN @ids`, needs `CREATE TYPE ... AS TABLE` in the catalog and a parameter type the
plugin can bind as `SqlDbType.Structured`).
- Cases: [joins/cross_apply](cases/joins/cross_apply.sql), [json/openjson](cases/json/openjson.sql),
  [programmability/string_split](cases/programmability/string_split.sql), [programmability/inline_table_function](cases/programmability/inline_table_function.sql),
  [programmability/multi_statement_table_function](cases/programmability/multi_statement_table_function.sql),
  [programmability/table_valued_parameter](cases/programmability/table_valued_parameter.sql),
  [select/table_value_constructor](cases/select/table_value_constructor.sql), [setops/pivot_unpivot](cases/setops/pivot_unpivot.sql),
  [expressions/sql2022_functions](cases/expressions/sql2022_functions.sql) (`GENERATE_SERIES`),
  [xml/xml_methods](cases/xml/xml_methods.sql) (`CROSS APPLY ... .nodes()`)

## S3. Date function types are missing (sqlc)
The updated pin no longer reports `unknown column "day"` or `unknown column "week"`. The date-functions case now
generates and compiles, but sqlc omits the types of `@days` (SQL Server: `int`), `@until` (`datetimeoffset(7)`) and
several result columns. The SQL Server 2022 functions case still fails on `GENERATE_SERIES` (S2).
- Case: [expressions/datetime_functions](cases/expressions/datetime_functions.sql)

## S4. DDL the catalog does not understand (sqlc)
- `CREATE VIEW` and `CREATE SYNONYM`: querying them fails (`relation "public"."author_books" ... no rows`).
  Cases: [ddl/view](cases/ddl/view.sql), [ddl/synonym](cases/ddl/synonym.sql)
- Computed columns `full_name AS (...)` [PERSISTED]: `missing type name`; SQL Server derives the type from the
  expression. Case: [ddl/computed_columns](cases/ddl/computed_columns.sql)
- Alias types `CREATE TYPE dbo.email FROM NVARCHAR(320) NOT NULL`: columns and parameters come through as
  `email_address` instead of `nvarchar(320)` (and NOT NULL). Case: [ddl/alias_type](cases/ddl/alias_type.sql)
- `EXEC sp_rename 'authors.bio', 'biography', 'COLUMN'` (how T-SQL renames a column) is ignored. Case: [ddl/sp_rename_column](cases/ddl/sp_rename_column.sql)
- The default schema is reported as `public` (and listed twice in the catalog); SQL Server calls it `dbo`.

## S5. Expressions without a result type (sqlc)
These come through with an empty type, so a typed client can only use `object`. SQL Server's types are in the report details.
- String: `SUBSTRING`, `LEFT`, `RIGHT`, `REPLACE`, `CHARINDEX`, `PATINDEX`, `REVERSE`, `REPLICATE`, `STUFF`, `CONCAT`,
  `CONCAT_WS`, `FORMAT`, `QUOTENAME`, `TRANSLATE`, `STRING_AGG`, `STRING_ESCAPE`
- Math: `ABS`, `ROUND`, `CEILING`, `FLOOR`, `POWER`, `SQRT`, `SIGN`, `PI`, `RAND`; aggregates `STDEV`, `VAR`, `APPROX_COUNT_DISTINCT`, `GROUPING`
- Window: `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `LAG`, `LEAD`, `FIRST_VALUE`, `LAST_VALUE`, `PERCENTILE_CONT`, `PERCENTILE_DISC`
- Conditional / conversion: `ISNULL`, `NULLIF`, `IIF`, `CHOOSE`, `PARSE`, `TRY_PARSE`, `GREATEST`, `LEAST`, `AT TIME ZONE`, `SWITCHOFFSET`
- JSON: `JSON_VALUE`, `JSON_QUERY`, `ISJSON`, `JSON_MODIFY`, `JSON_OBJECT`, `JSON_ARRAY`
- System: `@@ROWCOUNT`, `IDENT_CURRENT`, `DB_NAME`, `SUSER_SNAME`, `HASHBYTES`, `CHECKSUM`, `NEXT VALUE FOR`, scalar user-defined functions
- Wrong types: `N'...'` literals are typed `varchar` (SQL Server: `nvarchar`), `decimal * int` is typed `bigint` (SQL Server: `decimal`).
- Cases: see every 🟠 "has no type" in the report, e.g. [expressions/string_functions](cases/expressions/string_functions.sql),
  [window/ranking](cases/window/ranking.sql), [expressions/math_functions](cases/expressions/math_functions.sql),
  [json/json_value_query](cases/json/json_value_query.sql), [select/unicode_literals](cases/select/unicode_literals.sql),
  [expressions/arithmetic](cases/expressions/arithmetic.sql)

## S6. Nullability of outer joins and grouping extensions (sqlc)
Columns from the nullable side of `LEFT` / `RIGHT` / `FULL OUTER JOIN`, and the grouping columns of `ROLLUP` /
`CUBE` / `GROUPING SETS`, are reported NOT NULL; a generated reader then fails at runtime on a NULL.
- Cases: [joins/inner_left_right_full](cases/joins/inner_left_right_full.sql), [aggregate/rollup_cube_grouping_sets](cases/aggregate/rollup_cube_grouping_sets.sql)

## S7. Parameters missing or untyped (sqlc)
Missing (the generated code would not bind them): `UPDATE TOP (@n)`, `DELETE TOP (@n)`, `FOR SYSTEM_TIME AS OF @at`,
`AT TIME ZONE @tz`, `TRY_PARSE(@text AS ...)`, `IS DISTINCT FROM @bio`.
Untyped although SQL Server knows the type: a parameter in an `INSERT ... SELECT` list, `ISNULL(@p, '%')`,
`GREATEST(price, @floor)`, `HASHBYTES('SHA2_256', @payload)`, a scalar UDF argument, `JSON_VALUE(...) = @kind`.
- Cases: [update/top](cases/update/top.sql), [delete/top](cases/delete/top.sql), [ddl/temporal_table](cases/ddl/temporal_table.sql),
  [expressions/at_time_zone](cases/expressions/at_time_zone.sql), [expressions/cast_convert](cases/expressions/cast_convert.sql),
  [expressions/is_distinct_from](cases/expressions/is_distinct_from.sql), [insert/insert_select](cases/insert/insert_select.sql),
  [expressions/coalesce_isnull_nullif](cases/expressions/coalesce_isnull_nullif.sql), [expressions/greatest_least](cases/expressions/greatest_least.sql)

## S8. Result shape (sqlc)
- `FOR JSON` / `FOR XML` return one `nvarchar(max)` / `xml` column, not the selected columns.
  Cases: [json/for_json](cases/json/for_json.sql), [xml/for_xml](cases/xml/for_xml.sql)
- `INSERT ...; SELECT SCOPE_IDENTITY()` reports no result column. Case: [annotations/execlastid_scope_identity](cases/annotations/execlastid_scope_identity.sql)

## S9. A terminating semicolon is required (sqlc)
`missing semicolon at end of file`; statement splitting in `engine/mssql/parse.go` relies on `;`, but teesql already
returns statement boundaries. Case: [select/no_semicolon_terminator](cases/select/no_semicolon_terminator.sql)

## S10. Identifiers are lowercased (sqlc)
`SELECT id AS [Author Id]` comes back as `author id`; SQL Server keeps `Author Id` (Minor in the report, but names
matter to clients that map by name). Case: [select/quoted_aliases](cases/select/quoted_aliases.sql)

## S11. Recursive CTEs (sqlc)
`WITH numbers (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM numbers ...)` fails: the CTE is looked up as a table.
Case: [cte/recursive_cte](cases/cte/recursive_cte.sql)

## Parser fixes shipped in teesql v1.2.0

[teesql #68](https://github.com/sqlc-dev/teesql/pull/68) fixed all four parser bugs. The current matrix distinguishes parser fixes from end-to-end support:

| Parser issue | Current outcome |
|--------------|-----------------|
| [#64](https://github.com/sqlc-dev/teesql/issues/64) `MERGE ... USING (VALUES ...) AS source (cols)` | Parses, but sqlc still drops [merge/merge_upsert](cases/merge/merge_upsert.sql) (S1). |
| [#65](https://github.com/sqlc-dev/teesql/issues/65) `MESSAGE` as an identifier | [insert/schema_scoped](cases/insert/schema_scoped.sql) passes with both builds. [annotations/copyfrom_schema_scoped](cases/annotations/copyfrom_schema_scoped.sql) passes with both builds (the `:copyfrom` panic was fixed in sqlc v1.32.0). Both cases ran successfully against SQL Server 2022 with generated driver and Dapper code. |
| [#66](https://github.com/sqlc-dev/teesql/issues/66) Nested block comments | [select/comments](cases/select/comments.sql) passes with both builds and ran successfully against SQL Server 2022 with generated driver and Dapper code. |
| [#67](https://github.com/sqlc-dev/teesql/issues/67) XML `.query()` | Parses, but [xml/xml_methods](cases/xml/xml_methods.sql) still fails sqlc analysis on `CROSS APPLY` (S2). |
