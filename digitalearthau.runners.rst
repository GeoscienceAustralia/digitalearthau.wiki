
digitalearthau.runners package
******************************


Submodules
==========


digitalearthau.runners.celery_environment module
================================================

**digitalearthau.runners.celery_environment.launch_celery_worker_environment(task_desc: digitalearthau.runners.model.TaskDescription, redis_params: dict, workers_per_node: int = None)**


digitalearthau.runners.model module
===================================

Model objects for tracking the state and outputs of a task in NCI,
such as log locations, pbs parameters etc.

**class digitalearthau.runners.model.DefaultJobParameters**

   Bases: ``tuple``

   Input (“user”) parameters for the job.

   These will often be stored or shown as a way to distinguish the task.

   **property output_products**

      Alias for field number 2

   **property query**

      Alias for field number 0

   **property source_products**

      Alias for field number 1

**class digitalearthau.runners.model.PbsParameters**

   Bases: ``tuple``

   PBS-running context: options to be reused if a task needs to submit further tasks

   (Any args specific to the task being run are excluded: CPU/memory/nodes
      because any subtasks have different values…)

   **property env_vars**

      Alias for field number 2

   **property extra_qsub_args**

      Alias for field number 4

   **property project**

      Alias for field number 0

   **property queue**

      Alias for field number 1

   **property umask**

      Alias for field number 3

**class digitalearthau.runners.model.TaskAppState**

   Bases: ``tuple``

   Common state for apps using the task_app framework.

   **property config_path**

      Alias for field number 0

   **property pbs_parameters**

      Alias for field number 2

   **property task_serialisation_path**

      Alias for field number 1

**class digitalearthau.runners.model.TaskDescription**

   Bases: ``tuple``

   Representation of a task that has been submitted

   It contains information useful to jobs: such as log locations, how to create
   subtasks, information about the job for provenance etc.

   It could correspond to several pbs jobs.

   **property events_path**

      Alias for field number 2

   **property jobs_path**

      Alias for field number 6

   **property logs_path**

      Alias for field number 3

   **property parameters**

      Alias for field number 4

   **property runtime_state**

      Alias for field number 5

   **property task_dt**

      Alias for field number 1

   **property type_**

      Alias for field number 0


digitalearthau.runners.util module
==================================

**digitalearthau.runners.util.init_task_app(job_type: str, source_products: List[str], output_products: List[str], datacube_query_args: dict, app_config_path: pathlib.Path, pbs_project: str, pbs_queue: str) -> Tuple[digitalearthau.runners.model.TaskDescription, pathlib.Path]**

   Convenience function for creating and writing a task description
   for an app using the task_app framework

   Creates a work directory and sets up the common folder structure.

**digitalearthau.runners.util.submit_subjob(name: str, task_desc: digitalearthau.runners.model.TaskDescription, command: List[str], qsub_params) -> str**

   Convenience method for submitting a sub job under the given task_desc

   It will set up output locations and pbs parameters for you.

   Sub-job name should be unique for the task_desc.


Module contents
===============
