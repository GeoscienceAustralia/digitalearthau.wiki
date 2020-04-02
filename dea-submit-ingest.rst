
Dea-Submit-Ingest
*****************


dea-submit-ingest
=================

.. code-block:: shell

   dea-submit-ingest [OPTIONS] COMMAND [ARGS]...


fix
---

Rewrites files with metadata from the config, using a two stage PBS job submission.

.. code-block:: shell

   dea-submit-ingest fix [OPTIONS] PRODUCT_NAME YEAR

-[ Options ]-

``-C, --config, --config_file <config>``

``-v, --verbose``

   Use multiple times for more verbosity

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``-n, --nodes <nodes>``

   Number of nodes to request  [required]

``-t, --walltime <walltime>``

   Number of hours (range: 1-48hrs) to request

``--name <name>``

   Job name to use

``-m, --email-options <email_options>``

   Send Email when execution is,
   [a = aborted | b = begins | e = ends | n = do not send email]

   :Options:         
      a|b|e|n|ae|ab|be|abe

``-M, --email-id <email_id>``

   Email Recipient List

-[ Arguments ]-

``PRODUCT_NAME``

   Required argument

``YEAR``

   Required argument


list
----

List available products to ingest.

.. code-block:: shell

   dea-submit-ingest list [OPTIONS]


qsub
----

Submits an ingest job, using a two stage PBS job submission.

.. code-block:: shell

   dea-submit-ingest qsub [OPTIONS] PRODUCT_NAME YEAR

-[ Options ]-

``-C, --config, --config_file <config>``

``-v, --verbose``

   Use multiple times for more verbosity

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``-n, --nodes <nodes>``

   Number of nodes to request  [required]

``-t, --walltime <walltime>``

   Number of hours (range: 1-48hrs) to request

``--name <name>``

   Job name to use

``--allow-product-changes``

   allow changes to product definition

``-m, --email-options <email_options>``

   Send Email when execution is,
   [a = aborted | b = begins | e = ends | n = do not send email]

   :Options:         
      a|b|e|n|ae|ab|be|abe

``-M, --email-id <email_id>``

   Email Recipient List

``-W, --job-attributes <job_attributes>``

   Setting job attributes
   <attribute>=<value>

``-c, --app-config <app_config>``

   Ingest configuration file

``--queue-size <queue_size>``

   Ingest task queue size

-[ Arguments ]-

``PRODUCT_NAME``

   Required argument

``YEAR``

   Required argument


stack
-----

Stacks a year of tiles into a single NetCDF, using a two stage PBS job submission.

.. code-block:: shell

   dea-submit-ingest stack [OPTIONS] PRODUCT_NAME YEAR

-[ Options ]-

``-C, --config, --config_file <config>``

``-v, --verbose``

   Use multiple times for more verbosity

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``-n, --nodes <nodes>``

   Number of nodes to request  [required]

``-t, --walltime <walltime>``

   Number of hours (range: 1-48hrs) to request

``--name <name>``

   Job name to use

``-m, --email-options <email_options>``

   Send Email when execution is,
   [a = aborted | b = begins | e = ends | n = do not send email]

   :Options:         
      a|b|e|n|ae|ab|be|abe

``-M, --email-id <email_id>``

   Email Recipient List

-[ Arguments ]-

``PRODUCT_NAME``

   Required argument

``YEAR``

   Required argument
