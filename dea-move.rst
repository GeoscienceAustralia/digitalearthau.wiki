
Dea-Move
********


dea-move
========

Move the given folder of datasets into the given destination folder.

This will checksum the data, copy it to the destination, and mark the original as archived in the DEA index.

Notes:

* An operator can later run dea-clean to trash the archived original locations.

* Source datasets with failing checksums will be left as-is, with a warning logged.

* Both the source(s) and destination paths are expected to be paths containing existing DEA collections.

(See collections.py and paths.py)

.. code-block:: shell

   dea-move [OPTIONS] [PATHS]...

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

``--dry-run``

``--checksum, --no-checksum``

``-d, --destination <destination>``

   Base folder where datasets will be placed inside  [required]

-[ Arguments ]-

``PATHS``

   Optional argument(s)
