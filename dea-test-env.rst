
Dea-Test-Env
************


dea-test-env
============

Set up and tear down test database environments at the NCI.

.. code-block:: shell

   dea-test-env [OPTIONS] COMMAND [ARGS]...

-[ Options ]-

``-C, --config-file <config_file>``

   Database configuration file.

``-E, --test-env <test_env>``

   Test environment section in database configuration.  [default: NCI-test]

-[ Commands ]-

``check``

   Check which test database to connect to.

``migrate``

   Migrate datasets.

``setup``

   Setup a test database environment.

``teardown``

   Teardown a test database environment.
