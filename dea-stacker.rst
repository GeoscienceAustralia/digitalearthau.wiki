
Dea-Stacker
***********


dea-stacker
===========

DEA Stacker

A DEA version of *stacker* from ODC

Uses the exact same implementation, but wraps it in QSUB Running/Event logging goodness.

As such, it is a three step process, with the second two happening automatically after the first:

1. Submit

..

   Submit a single threaded PBS job to calculate how big the requested job is.
   This step executes very quickly, creates the ‘job’ directory which groups log files
   and metadata for the full job, then finally schedules a ‘generate’ job to run using
   PBS qsub.

1. Generate

..

   Run as a single threaded process inside PBS to:
   calculate how much work is required,
   write the tasks out to a task file and then
   schedule another PBS job of an appropriate size to ‘Run’ the stacking

1. Run

..

   Do all of the stacking. Spin up a Redis queue and use celery to farm the tasks
   out across a large PBS job.

.. code-block:: shell

   dea-stacker [OPTIONS] COMMAND [ARGS]...

-[ Options ]-

``--version``

   Show the version and exit.


generate
--------

Generate Tasks into file and Queue PBS job to process them

.. code-block:: shell

   dea-stacker generate [OPTIONS]

-[ Options ]-

``--no-qsub``

   Skip submitting qsub for next step

``--task-desc <task_desc_file>``

   Task environment description file  [required]

``-v, --verbose``

   Use multiple times for more verbosity

``--log-queries``

   Print database queries.


run
---

Process all tasks in a task file

.. code-block:: shell

   dea-stacker run [OPTIONS]

-[ Options ]-

``--dry-run``

   Check if output files already exist

``--task-desc <task_desc_file>``

   Task environment description file  [required]

``--qsub <qsub>``

   Launch via qsub, supply comma or new-line separated list of parameters. Try –qsub=help.

``--workers-per-node <workers_per_node>``

   For code that parallelizes over cores

``--queue-size <queue_size>``

   Overwrite defaults for queue size

``--celery <celery>``

   Use celery backend for parallel computation. Supply redis server address, or “pbs-launch” to launch redis server and workers when running under pbs.

``--dask <dask>``

   Use dask.distributed backend for parallel computation. Supply address of dask scheduler.

``--parallel <parallel>``

   Run locally in parallel

``-C, --config, --config_file <config>``

``-v, --verbose``

   Use multiple times for more verbosity


submit
------

Kick off two stage PBS job

.. code-block:: shell

   dea-stacker submit [OPTIONS]

-[ Options ]-

``-P, --project <project>``

``-q, --queue <queue>``

   :Options:         
      normal|express

``--year <time_range>``

   Limit the process to a particular year

``--no-qsub``

   Skip submitting job

``--app-config <app_config>``

   App configuration file

``-C, --config, --config_file <config>``

``-v, --verbose``

   Use multiple times for more verbosity
