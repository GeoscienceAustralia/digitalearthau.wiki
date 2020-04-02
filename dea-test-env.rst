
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


check
-----

Check which test database to connect to.

.. code-block:: shell

   dea-test-env check [OPTIONS]


migrate
-------

Migrate datasets from source database to target database.
Supports query expressions like ``datacube``.
Additionally, multiple products may be specified with
multiple ``--product`` options.

.. code-block:: shell

   dea-test-env migrate [OPTIONS] [EXPRESSIONS]...

-[ Options ]-

``-S, --source-env <source_env>``

   Source environment in database configuration  [default: datacube]

``-p, --product <product>``

   Product(s) to retrieve.

-[ Arguments ]-

``EXPRESSIONS``

   Optional argument(s)


setup
-----

Setup a test database environment.

.. code-block:: shell

   dea-test-env setup [OPTIONS]

-[ Options ]-

``--init-users, --no-init-users``

   Include user roles and grants.  [default: True]


teardown
--------

Teardown a test database environment.

.. code-block:: shell

   dea-test-env teardown [OPTIONS]
