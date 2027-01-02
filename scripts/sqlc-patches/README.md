# sqlc patches for SQL Server (mssql) support

sqlc v1.32.0 is the first release with the mssql engine, but it is still missing a few things this plugin relies on.
These patches apply on top of the sqlc release CI pins (`SQLC_VERSION` in [`scripts/tool-versions.env`](../tool-versions.env)) and are tracked upstream (sqlc doesn't accept pull requests, so they're offered through issues):

1. `0001` - the mssql dialect for the query preprocessor (`sqlc.arg`, `sqlc.narg`, `sqlc.slice`, `sqlc.embed`
   become `@name` / `/*SLICE:name*/@name` / `table.*`) and `sqlc.embed` support in the core analysis path
   (which every engine on that path lacked). Without it, v1.32.0 leaves the macros in the SQL text as they are and
   drops their parameters, and `sqlc.embed` fails with `unknown column`. Upstream: sqlc-dev/sqlc#4839 (overlaps #4687).
2. `0002` - `TRUNCATE TABLE` (statements the converter does not know are silently dropped from the output).
   Upstream: sqlc-dev/sqlc#4840 (and #4752).
3. `0003` - parameter names are case-insensitive (`@Name` and `@name` are one parameter), as in SQL Server. Only
   needed once `0001` routes SQL Server through the preprocessor; part of sqlc-dev/sqlc#4839.

The `:copyfrom` panic on `INSERT ... VALUES` that an earlier patch fixed is fixed upstream in v1.32.0.

`build_sqlc.sh [dir]` builds `dir/sqlc-upstream` (the pinned release as is) and `dir/sqlc` (with the patches); CI
(`.github/workflows/mssql.yml`) and `make sqlc-generate-mssql` / `make mssql-syntax-matrix` use them.

Bumping `SQLC_VERSION` also moves these patches: if they no longer apply, `.github/workflows/mssql.yml` fails. To rebase
them, check out the new tag in a sqlc clone, `git am -3` the patches, resolve conflicts, then
`git format-patch <tag> -o scripts/sqlc-patches/`.

Everything else sqlc misses for SQL Server is listed, case by case, in the
[T-SQL syntax matrix](../../end2end/MssqlSyntaxMatrix/REPORT.md).
