SHELL 		:= /bin/bash
PWD 		:= $(shell pwd)

dotnet-build:
	dotnet build

.PHONY: unit-tests
unit-tests:
	cd unit-tests && \
	dotnet test RepositoryTests && \
	SQLCCACHE=./; sqlc generate && \
	dotnet test CodegenTests

generate-end2end-tests:
	./end2end/scripts/generate_tests.sh

# process type plugin
dotnet-publish-process:
	dotnet publish LocalRunner -c release --output dist/

sync-sqlc-options:
	./scripts/sync_sqlc_options.sh

sqlc-generate-requests: dotnet-publish-process
	SQLCCACHE=./; sqlc -f sqlc.request.generated.yaml generate

sqlc-generate: sync-sqlc-options dotnet-publish-process sqlc-generate-requests
	SQLCCACHE=./; sqlc -f sqlc.local.generated.yaml generate

# SQL Server (experimental): needs sqlc v1.32.0 with scripts/sqlc-patches applied, see scripts/sqlc-patches/README.md
SQLC_MSSQL ?= bin/sqlc
sqlc-generate-mssql: sync-sqlc-options dotnet-publish-process
	$(SQLC_MSSQL) -f sqlc.mssql.request.generated.yaml generate
	$(SQLC_MSSQL) -f sqlc.mssql.local.generated.yaml generate

test-plugin: unit-tests sqlc-generate generate-end2end-tests dotnet-build run-end2end-tests

# WASM type plugin
# Source files that should trigger a rebuild
WASM_SOURCES := $(shell find WasmRunner -name '*.cs' -o -name '*.csproj' 2>/dev/null | grep -v '/bin/' | grep -v '/obj/') \
                $(shell find SqlcGenCsharp -name '*.cs' -o -name '*.csproj' 2>/dev/null | grep -v '/bin/' | grep -v '/obj/' || true)

# Final output file - this is what we check for caching
WASM_PLUGIN_OUTPUT := dist/plugin.wasm

# Make setup-wasm-plugin depend on the actual output file (not phony)
setup-wasm-plugin: $(WASM_PLUGIN_OUTPUT)
	@echo "WASM plugin is up to date"

# Build and copy plugin if output doesn't exist or sources are newer
$(WASM_PLUGIN_OUTPUT): $(WASM_SOURCES)
	dotnet publish WasmRunner -c release --output dist/
	./scripts/wasm/copy_plugin_to.sh dist
	./scripts/wasm/update_sha.sh sqlc.ci.yaml

# SQL Server syntax matrix (needs SQL Server running); builds come from scripts/sqlc-patches/build_sqlc.sh
SQLC_UPSTREAM ?= bin/sqlc-upstream
SQLC_PATCHED ?= bin/sqlc
SQLC_REF := v$(shell grep '^SQLC_VERSION=' scripts/tool-versions.env | cut -d= -f2)
mssql-syntax-matrix: dotnet-publish-process
	dotnet run --project end2end/MssqlSyntaxMatrix -- \
		--sqlc "upstream=$(SQLC_UPSTREAM)@sqlc $(SQLC_REF)" \
		--sqlc "patched=$(SQLC_PATCHED)@sqlc $(SQLC_REF) + scripts/sqlc-patches" \
		--compile

run-end2end-tests:
	./end2end/scripts/run_tests.sh

# Benchmarks
sqlc-generate-benchmark:
	SQLCCACHE=./; sqlc -f benchmark/sqlc.yaml generate

run-benchmark-sqlite-reads: sqlc-generate-benchmark
	./benchmark/scripts/run_single_benchmark.sh sqlite reads

run-benchmark-sqlite-writes: sqlc-generate-benchmark
	./benchmark/scripts/run_single_benchmark.sh sqlite writes

run-benchmark-postgresql-reads: sqlc-generate-benchmark
	./benchmark/scripts/run_single_benchmark.sh postgresql reads

run-benchmark-postgresql-writes: sqlc-generate-benchmark
	./benchmark/scripts/run_single_benchmark.sh postgresql writes

run-benchmark-mysql-reads: sqlc-generate-benchmark
	./benchmark/scripts/run_single_benchmark.sh mysql reads

run-benchmark-mysql-writes: sqlc-generate-benchmark
	./benchmark/scripts/run_single_benchmark.sh mysql writes

# Manual
generate-protobuf:
	./scripts/generate_protobuf.sh

dotnet-format:
	dotnet format \
		--exclude GeneratedProtobuf \
		--exclude examples \
		--exclude benchmark/*SqlcImpl
