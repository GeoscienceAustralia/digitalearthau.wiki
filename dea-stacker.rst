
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

-[ Commands ]-

``generate``

   Generate Tasks into file and Queue PBS job to…

``run``

   Process all tasks in a task file

``submit``

   Kick off two stage PBS job
