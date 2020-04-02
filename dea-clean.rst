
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

-[ Commands ]-

``archived``

   Clean-up archived locations.
