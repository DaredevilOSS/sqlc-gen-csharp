/home/runner/work/sqlc-gen-csharp/sqlc-gen-csharp/docs/ExamplesDocGen/ExampleDocGen.csproj : warning NU1903: Package 'YamlDotNet' 16.3.0 has a known high severity vulnerability, https://github.com/advisories/GHSA-r5w3-c3gf-w53h
/home/runner/work/sqlc-gen-csharp/sqlc-gen-csharp/docs/ExamplesDocGen/ExampleDocGen.csproj : warning NU1903: Package 'YamlDotNet' 16.3.0 has a known high severity vulnerability, https://github.com/advisories/GHSA-r5w3-c3gf-w53h
# Examples
<details>
<summary>QuickStartPostgresDalGen</summary>

## Engine `postgresql`: [QuickStartPostgresDalGen](examples/QuickStartPostgresDalGen)
### [Schema](examples/config/postgresql/authors/schema.sql) | [Queries](examples/config/postgresql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/QuickStartPostgresDalGen.cs)
### Config
```yaml
```

</details>

<details>
<summary>QuickStartMySqlDalGen</summary>

## Engine `mysql`: [QuickStartMySqlDalGen](examples/QuickStartMySqlDalGen)
### [Schema](examples/config/mysql/authors/schema.sql) | [Queries](examples/config/mysql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/QuickStartMySqlDalGen.cs)
### Config
```yaml
```

</details>

<details>
<summary>QuickStartSqliteDalGen</summary>

## Engine `sqlite`: [QuickStartSqliteDalGen](examples/QuickStartSqliteDalGen)
### [Schema](examples/config/sqlite/authors/schema.sql) | [Queries](examples/config/sqlite/authors/query.sql) | [End2End Test](end2end/EndToEndTests/QuickStartSqliteDalGen.cs)
### Config
```yaml
```

</details>

<details>
<summary>Npgsql</summary>

## Engine `postgresql`: [NpgsqlExample](examples/NpgsqlExample)
### [Schema](examples/config/postgresql/authors/schema.sql) | [Queries](examples/config/postgresql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/NpgsqlTester.cs)
### Config
```yaml
driverVersion: 8.0.6
useAsyncSuffix: true
useCancellationToken: false
useDapper: false
targetFramework: net8.0
generateCsproj: true
namespaceName: NpgsqlExampleGen
overrides:
- column: "GetPostgresFunctions:max_integer"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetPostgresFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetPostgresFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "GetPostgresSpecialTypesCnt:c_json"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "GetPostgresSpecialTypesCnt:c_jsonb"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_xml_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_macaddr8"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>NpgsqlDapper</summary>

## Engine `postgresql`: [NpgsqlDapperExample](examples/NpgsqlDapperExample)
### [Schema](examples/config/postgresql/authors/schema.sql) | [Queries](examples/config/postgresql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/NpgsqlDapperTester.cs)
### Config
```yaml
dapperVersion: 2.1.66
useDapper: true
targetFramework: net10.0
generateCsproj: true
namespaceName: NpgsqlDapperExampleGen
overrides:
- column: "GetPostgresFunctions:max_integer"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetPostgresFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetPostgresFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "GetPostgresSpecialTypesCnt:c_json"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "GetPostgresSpecialTypesCnt:c_jsonb"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_xml_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_macaddr8"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>NpgsqlLegacy</summary>

## Engine `postgresql`: [NpgsqlLegacyExample](examples/NpgsqlLegacyExample)
### [Schema](examples/config/postgresql/authors/schema.sql) | [Queries](examples/config/postgresql/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/NpgsqlTester.cs)
### Config
```yaml
useDapper: false
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: NpgsqlLegacyExampleGen
overrides:
- column: "GetPostgresFunctions:max_integer"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetPostgresFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetPostgresFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "GetPostgresSpecialTypesCnt:c_json"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "GetPostgresSpecialTypesCnt:c_jsonb"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_xml_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_macaddr8"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>NpgsqlDapperLegacy</summary>

## Engine `postgresql`: [NpgsqlDapperLegacyExample](examples/NpgsqlDapperLegacyExample)
### [Schema](examples/config/postgresql/authors/schema.sql) | [Queries](examples/config/postgresql/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/NpgsqlDapperTester.cs)
### Config
```yaml
useDapper: true
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: NpgsqlDapperLegacyExampleGen
overrides:
- column: "GetPostgresFunctions:max_integer"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetPostgresFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetPostgresFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "GetPostgresSpecialTypesCnt:c_json"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "GetPostgresSpecialTypesCnt:c_jsonb"
  csharp_type:
    type: "JsonElement"
    notNull: false
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_xml_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_macaddr8"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MySqlConnector</summary>

## Engine `mysql`: [MySqlConnectorExample](examples/MySqlConnectorExample)
### [Schema](examples/config/mysql/authors/schema.sql) | [Queries](examples/config/mysql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/MySqlConnectorTester.cs)
### Config
```yaml
useDapper: false
targetFramework: net9.0
generateCsproj: true
namespaceName: MySqlConnectorExampleGen
overrides:
- column: "GetMysqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMysqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMysqlFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MySqlConnectorDapper</summary>

## Engine `mysql`: [MySqlConnectorDapperExample](examples/MySqlConnectorDapperExample)
### [Schema](examples/config/mysql/authors/schema.sql) | [Queries](examples/config/mysql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/MySqlConnectorDapperTester.cs)
### Config
```yaml
useDapper: true
targetFramework: net8.0
generateCsproj: true
namespaceName: MySqlConnectorDapperExampleGen
overrides:
- column: "GetMysqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMysqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMysqlFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MySqlConnectorLegacy</summary>

## Engine `mysql`: [MySqlConnectorLegacyExample](examples/MySqlConnectorLegacyExample)
### [Schema](examples/config/mysql/authors/schema.sql) | [Queries](examples/config/mysql/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/MySqlConnectorTester.cs)
### Config
```yaml
overrideDriverVersion: 2.4.0
withAsyncSuffix: true
withCancellationToken: false
useDapper: false
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: MySqlConnectorLegacyExampleGen
overrides:
- column: "GetMysqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMysqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMysqlFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MySqlConnectorDapperLegacy</summary>

## Engine `mysql`: [MySqlConnectorDapperLegacyExample](examples/MySqlConnectorDapperLegacyExample)
### [Schema](examples/config/mysql/authors/schema.sql) | [Queries](examples/config/mysql/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/MySqlConnectorDapperTester.cs)
### Config
```yaml
overrideDapperVersion: 2.1.66
useDapper: true
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: MySqlConnectorDapperLegacyExampleGen
overrides:
- column: "GetMysqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMysqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMysqlFunctions:max_timestamp"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_json_string_override"
  csharp_type:
    type: "string"
    notNull: false
- column: "*:c_timestamp_noda_instant_override"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>Sqlite</summary>

## Engine `sqlite`: [SqliteExample](examples/SqliteExample)
### [Schema](examples/config/sqlite/authors/schema.sql) | [Queries](examples/config/sqlite/authors/query.sql) | [End2End Test](end2end/EndToEndTests/SqliteTester.cs)
### Config
```yaml
useDapper: false
targetFramework: net10.0
generateCsproj: true
namespaceName: SqliteExampleGen
overrides:
- column: "GetSqliteFunctions:max_integer"
  csharp_type:
    type: "int"
- column: "GetSqliteFunctions:max_varchar"
  csharp_type:
    type: "string"
- column: "GetSqliteFunctions:max_real"
  csharp_type:
    type: "decimal"
- column: "*:c_text_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_integer_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_text_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_integer_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_text_noda_instant_override"
  csharp_type:
    type: "Instant"
- column: "*:c_integer_noda_instant_override"
  csharp_type:
    type: "Instant"
```

</details>

<details>
<summary>SqliteDapper</summary>

## Engine `sqlite`: [SqliteDapperExample](examples/SqliteDapperExample)
### [Schema](examples/config/sqlite/authors/schema.sql) | [Queries](examples/config/sqlite/authors/query.sql) | [End2End Test](end2end/EndToEndTests/SqliteDapperTester.cs)
### Config
```yaml
useDapper: true
targetFramework: net9.0
generateCsproj: true
namespaceName: SqliteDapperExampleGen
overrides:
- column: "GetSqliteFunctions:max_integer"
  csharp_type:
    type: "int"
- column: "GetSqliteFunctions:max_varchar"
  csharp_type:
    type: "string"
- column: "GetSqliteFunctions:max_real"
  csharp_type:
    type: "decimal"
- column: "*:c_text_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_integer_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_text_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_integer_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_text_noda_instant_override"
  csharp_type:
    type: "Instant"
- column: "*:c_integer_noda_instant_override"
  csharp_type:
    type: "Instant"
```

</details>

<details>
<summary>SqliteLegacy</summary>

## Engine `sqlite`: [SqliteLegacyExample](examples/SqliteLegacyExample)
### [Schema](examples/config/sqlite/authors/schema.sql) | [Queries](examples/config/sqlite/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/SqliteTester.cs)
### Config
```yaml
useDapper: false
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: SqliteLegacyExampleGen
overrides:
- column: "GetSqliteFunctions:max_integer"
  csharp_type:
    type: "int"
- column: "GetSqliteFunctions:max_varchar"
  csharp_type:
    type: "string"
- column: "GetSqliteFunctions:max_real"
  csharp_type:
    type: "decimal"
- column: "*:c_text_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_integer_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_text_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_integer_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_text_noda_instant_override"
  csharp_type:
    type: "Instant"
- column: "*:c_integer_noda_instant_override"
  csharp_type:
    type: "Instant"
```

</details>

<details>
<summary>SqliteDapperLegacy</summary>

## Engine `sqlite`: [SqliteDapperLegacyExample](examples/SqliteDapperLegacyExample)
### [Schema](examples/config/sqlite/authors/schema.sql) | [Queries](examples/config/sqlite/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/SqliteDapperTester.cs)
### Config
```yaml
useDapper: true
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: SqliteDapperLegacyExampleGen
overrides:
- column: "GetSqliteFunctions:max_integer"
  csharp_type:
    type: "int"
- column: "GetSqliteFunctions:max_varchar"
  csharp_type:
    type: "string"
- column: "GetSqliteFunctions:max_real"
  csharp_type:
    type: "decimal"
- column: "*:c_text_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_integer_datetime_override"
  csharp_type:
    type: "DateTime"
- column: "*:c_text_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_integer_bool_override"
  csharp_type:
    type: "bool"
- column: "*:c_text_noda_instant_override"
  csharp_type:
    type: "Instant"
- column: "*:c_integer_noda_instant_override"
  csharp_type:
    type: "Instant"
```

</details>

<details>
<summary>SqliteAsyncEnumerable</summary>

## Engine `sqlite`: [SqliteAsyncEnumerableExample](examples/SqliteAsyncEnumerableExample)
### [Schema](examples/config/sqlite/authors/schema.sql) | [Queries](examples/config/sqlite/authors/query.sql) | [End2End Test](end2end/EndToEndTests/SqliteAsyncEnumerableTester.cs)
### Config
```yaml
useDapper: false
useAsyncEnumerable: true
useCancellationToken: true
targetFramework: net10.0
generateCsproj: true
namespaceName: SqliteAsyncEnumerableExampleGen
```

</details>

<details>
<summary>NpgsqlDapperAsyncEnumerable</summary>

## Engine `postgresql`: [NpgsqlDapperAsyncEnumerableExample](examples/NpgsqlDapperAsyncEnumerableExample)
### [Schema](examples/config/postgresql/authors/schema.sql) | [Queries](examples/config/postgresql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/NpgsqlDapperAsyncEnumerableTester.cs)
### Config
```yaml
useDapper: true
useAsyncEnumerable: true
useCancellationToken: true
targetFramework: net10.0
generateCsproj: true
namespaceName: NpgsqlDapperAsyncEnumerableExampleGen
```

</details>

<details>
<summary>QuickStartMssqlDalGen</summary>

## Engine `mssql`: [QuickStartMssqlDalGen](examples/QuickStartMssqlDalGen)
### [Schema](examples/config/mssql/authors/schema.sql) | [Queries](examples/config/mssql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/QuickStartMssqlDalGen.cs)
### Config
```yaml
```

</details>

<details>
<summary>Mssql</summary>

## Engine `mssql`: [MssqlExample](examples/MssqlExample)
### [Schema](examples/config/mssql/authors/schema.sql) | [Queries](examples/config/mssql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/MssqlTester.cs)
### Config
```yaml
useDapper: false
targetFramework: net10.0
generateCsproj: true
namespaceName: MssqlExampleGen
overrides:
- column: "GetMssqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMssqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMssqlFunctions:max_datetime2"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_datetime2_instant"
  csharp_type:
    type: "Instant"
    notNull: false
- column: "*:c_datetimeoffset_instant"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MssqlDapper</summary>

## Engine `mssql`: [MssqlDapperExample](examples/MssqlDapperExample)
### [Schema](examples/config/mssql/authors/schema.sql) | [Queries](examples/config/mssql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/MssqlDapperTester.cs)
### Config
```yaml
useDapper: true
targetFramework: net9.0
generateCsproj: true
namespaceName: MssqlDapperExampleGen
overrides:
- column: "GetMssqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMssqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMssqlFunctions:max_datetime2"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_datetime2_instant"
  csharp_type:
    type: "Instant"
    notNull: false
- column: "*:c_datetimeoffset_instant"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MssqlLegacy</summary>

## Engine `mssql`: [MssqlLegacyExample](examples/MssqlLegacyExample)
### [Schema](examples/config/mssql/authors/schema.sql) | [Queries](examples/config/mssql/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/MssqlTester.cs)
### Config
```yaml
useDapper: false
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: MssqlLegacyExampleGen
overrides:
- column: "GetMssqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMssqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMssqlFunctions:max_datetime2"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_datetime2_instant"
  csharp_type:
    type: "Instant"
    notNull: false
- column: "*:c_datetimeoffset_instant"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MssqlDapperLegacy</summary>

## Engine `mssql`: [MssqlDapperLegacyExample](examples/MssqlDapperLegacyExample)
### [Schema](examples/config/mssql/authors/schema.sql) | [Queries](examples/config/mssql/authors/query.sql) | [End2End Test](end2end/EndToEndTestsLegacy/MssqlDapperTester.cs)
### Config
```yaml
useDapper: true
targetFramework: netstandard2.0
generateCsproj: true
namespaceName: MssqlDapperLegacyExampleGen
overrides:
- column: "GetMssqlFunctions:max_int"
  csharp_type:
    type: "int"
    notNull: false
- column: "GetMssqlFunctions:max_varchar"
  csharp_type:
    type: "string"
    notNull: false
- column: "GetMssqlFunctions:max_datetime2"
  csharp_type:
    type: "DateTime"
    notNull: true
- column: "*:c_datetime2_instant"
  csharp_type:
    type: "Instant"
    notNull: false
- column: "*:c_datetimeoffset_instant"
  csharp_type:
    type: "Instant"
    notNull: false
```

</details>

<details>
<summary>MssqlAsyncEnumerable</summary>

## Engine `mssql`: [MssqlAsyncEnumerableExample](examples/MssqlAsyncEnumerableExample)
### [Schema](examples/config/mssql/authors/schema.sql) | [Queries](examples/config/mssql/authors/query.sql) | [End2End Test](end2end/EndToEndTests/MssqlAsyncEnumerableTester.cs)
### Config
```yaml
useDapper: false
useAsyncEnumerable: true
useCancellationToken: true
targetFramework: net8.0
generateCsproj: true
namespaceName: MssqlAsyncEnumerableExampleGen
```

</details>
