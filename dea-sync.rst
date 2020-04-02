
Dea-Sync
********


dea-sync
========

Update a datacube index to the state of the filesystem.

This will update locations, trash or index new datasets, depending on the chosen options.

.. code-block:: shell

   dea-sync [OPTIONS] [COLLECTION_SPECIFIERS]...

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

``--cache-folder <cache_folder>``

``-j, --jobs <jobs>``

   Number of worker processes to use

``-f, --format <format_>``

   Input from file instead of scanning collections

``--index-missing``

   Index on-disk datasets that have never been indexed

``--trash-missing``

   Trash on-disk datasets that have never been indexed

``--update-locations``

   Update the locations in the index to reflect locations on disk

``--trash-archived``

   Trash any files that were archived at least ‘–min-trash-age’ hours ago

``--min-trash-age-hours``

   Minimum allowed archive age to trash a file

``-o, --output <output_file>``

   Output to file instead of stdout

-[ Arguments ]-

``COLLECTION_SPECIFIERS``

   Optional argument(s)
