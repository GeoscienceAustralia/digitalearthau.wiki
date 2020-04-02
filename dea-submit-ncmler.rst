
Dea-Submit-Ncmler
*****************


dea-submit-ncmler
=================

.. code-block:: shell

   dea-submit-ncmler [OPTIONS] COMMAND [ARGS]...


full
----

Submit a job to create the full stack of ncml

.. code-block:: shell

   dea-submit-ncmler full [OPTIONS] PRODUCT_NAME

-[ Options ]-

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``-t, --walltime <walltime>``

   Number of hours to request

``--data-subfolder-count <data_subfolder_count>``

``--name <name>``

   Job name to use

-[ Arguments ]-

``PRODUCT_NAME``

   Required argument


list
----

List available products

.. code-block:: shell

   dea-submit-ncmler list [OPTIONS]


nest
----

Submit a job to create a nested ncml stack

.. code-block:: shell

   dea-submit-ncmler nest [OPTIONS] PRODUCT_NAME [NESTED_YEARS]...

-[ Options ]-

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``-t, --walltime <walltime>``

   Number of hours to request

``--data-subfolder-count <data_subfolder_count>``

``--name <name>``

   Job name to use

-[ Arguments ]-

``PRODUCT_NAME``

   Required argument

``NESTED_YEARS``

   Optional argument(s)


update
------

Submit a job to update a single nested year

.. code-block:: shell

   dea-submit-ncmler update [OPTIONS] PRODUCT_NAME YEAR

-[ Options ]-

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``-t, --walltime <walltime>``

   Number of hours to request

``--data-subfolder-count <data_subfolder_count>``

``--name <name>``

   Job name to use

-[ Arguments ]-

``PRODUCT_NAME``

   Required argument

``YEAR``

   Required argument
