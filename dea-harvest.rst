
Dea-Harvest
***********


dea-harvest
===========

Convert an ISO19115 metadata document to a list of NetCDF global attributes

The ISO19115 metadata document can specified by a URL, filepath or CMI node ID.

If no output_path is given, the output is printed to screen.

.. code-block:: shell

   dea-harvest [OPTIONS] ISO [OUTPUT_PATH]

-[ Options ]-

``-m <mapping>``

   Mapping file of global attributes to xpath queries.

-[ Arguments ]-

``ISO``

   Required argument

``OUTPUT_PATH``

   Optional argument
