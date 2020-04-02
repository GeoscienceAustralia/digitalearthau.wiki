
Dea-Submit-Sync
***************


dea-submit-sync
===============

Submit PBS jobs to run dea-sync

Note that this is currently specific to tiled products, as it expects their folder naming conventions
when splitting up jobs. TODO generalise function task_split()

Example usage: dea-submit-sync 5fc /g/data/fk4/datacube/002/LS5_TM_FC

5fc is just the name for the job: subsequent resubmissions will not rerun jobs with the same name
if output files exist.

A run folder is used (defaulting to *runs* in current dir) for storing output status.

.. code-block:: shell

   dea-submit-sync [OPTIONS] [FOLDERS]...

-[ Options ]-

``--dry-run``

``-q, --queue <queue>``

   :Options:         
      normal|express

``-P, --project <project>``

``--work-folder <work_folder>``

``--cache-folder <cache_folder>``

``--max-jobs <max_jobs>``

   Maximum number of PBS jobs to allow (paths will be grouped to get under this limit)

``--concurrent-jobs <concurrent_jobs>``

   Number of PBS jobs to allow to *run* concurrently. The latter jobs will be submitted with run dependencies on earlier ones.

``--submit-limit <submit_limit>``

   Stop submitting after this many jobs. Useful for testing.

-[ Arguments ]-

``FOLDERS``

   Optional argument(s)
