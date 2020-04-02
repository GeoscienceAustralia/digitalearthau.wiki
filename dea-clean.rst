
Dea-Clean
*********


dea-clean
=========

Find and clean-up datasets.

On a clean-up, a dataset is moved to a *.trash* folder, and its
reference is removed from the index.

.. code-block:: shell

   dea-clean [OPTIONS] COMMAND [ARGS]...

-[ Options ]-

``--version``

``-v, --verbose``

   Use multiple times for more verbosity

``--log-file <log_file>``

   Specify log file

``-E, --env <env>``

``-C, --config, --config_file <config>``

``--log-queries``

   Print database queries.


archived
--------

Clean-up archived locations.

Find any locations within the given folders that have been archived in the index.

It will only trash locations that were archived more than min-trash-age-hours
ago (default: 3 days).

.. code-block:: shell

   dea-clean archived [OPTIONS] [FILES]...

-[ Options ]-

``--min-trash-age-hours <min_trash_age_hours>``

   Only trash locations that were archive at least this many hours ago.

``--dry-run``

   Don’t make any changes (ie. don’t trash anything)

-[ Arguments ]-

``FILES``

   Optional argument(s)
