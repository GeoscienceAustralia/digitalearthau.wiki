
Dea-System
**********


dea-system
==========

.. code-block:: shell

   dea-system [OPTIONS] COMMAND [ARGS]...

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


init
----

Initialise a DEA-configured datacube.

It does the equivalent of this:

..

   datacube -v system init –no-default-types
   datacube -v metadata_type add digitalearthau/config/metadata-types.yaml
   datacube -v product add digitalearthau/config/products/ls*_scenes.yaml

… and adds all ingest products too.

.. code-block:: shell

   dea-system init [OPTIONS]

-[ Options ]-

``--init-users, --no-init-users``

   Include user roles and grants. (default: true)
