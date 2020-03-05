
digitalearthau.testing package
******************************


Submodules
==========


digitalearthau.testing.factories module
=======================================

Methods for creating custom datacube/dea instance pytest fixtures.

**digitalearthau.testing.factories.db_fixture(config_fixture_name, scope='function')**

   Factory to create a pytest fixture for a Datacube PostgresDb

**digitalearthau.testing.factories.dea_index_fixture(index_fixture_name, scope='function')**

   Create a pytest fixture for a Datacube instance populated
   with DEA products/config.

**digitalearthau.testing.factories.index_fixture(db_fixture_name, scope='function')**

   Factory to create a pytest fixture for a Datacube index

**digitalearthau.testing.factories.remove_dynamic_indexes()**

   Clear any dynamically created indexes from the schema.


digitalearthau.testing.plugin module
====================================

**digitalearthau.testing.plugin.global_integration_cli_args(integration_config_paths: Iterable[str])**

   The first arguments to pass to a cli command for integration test configuration.

**digitalearthau.testing.plugin.integration_config_paths()**

**digitalearthau.testing.plugin.local_config(integration_config_paths)**

**digitalearthau.testing.plugin.pytest_report_header(config)**


Module contents
===============
