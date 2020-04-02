
digitalearthau package
**********************


Subpackages
===========

* `digitalearthau.harvest package <digitalearthau.harvest.rst>`_
  * `Submodules <digitalearthau.harvest.rst#submodules>`_
  * `digitalearthau.harvest.iso19115 module <digitalearthau.harvest.rst#module-digitalearthau.harvest.iso19115>`_
  * `digitalearthau.harvest.test_iso19115 module <digitalearthau.harvest.rst#module-digitalearthau.harvest.test_iso19115>`_
  * `Module contents <digitalearthau.harvest.rst#module-digitalearthau.harvest>`_
* `digitalearthau.runners package <digitalearthau.runners.rst>`_
  * `Submodules <digitalearthau.runners.rst#submodules>`_
  * `digitalearthau.runners.celery_environment module <digitalearthau.runners.rst#module-digitalearthau.runners.celery_environment>`_
  * `digitalearthau.runners.model module <digitalearthau.runners.rst#module-digitalearthau.runners.model>`_
  * `digitalearthau.runners.util module <digitalearthau.runners.rst#module-digitalearthau.runners.util>`_
  * `Module contents <digitalearthau.runners.rst#module-digitalearthau.runners>`_
* `digitalearthau.submit package <digitalearthau.submit.rst>`_
  * `Submodules <digitalearthau.submit.rst#submodules>`_
  * `digitalearthau.submit.ingest module <digitalearthau.submit.rst#module-digitalearthau.submit.ingest>`_
  * `digitalearthau.submit.ncmler module <digitalearthau.submit.rst#module-digitalearthau.submit.ncmler>`_
  * `Module contents <digitalearthau.submit.rst#module-digitalearthau.submit>`_
* `digitalearthau.sync package <digitalearthau.sync.rst>`_
  * `Submodules <digitalearthau.sync.rst#submodules>`_
  * `digitalearthau.sync.differences module <digitalearthau.sync.rst#module-digitalearthau.sync.differences>`_
  * `digitalearthau.sync.fixes module <digitalearthau.sync.rst#module-digitalearthau.sync.fixes>`_
  * `digitalearthau.sync.scan module <digitalearthau.sync.rst#module-digitalearthau.sync.scan>`_
  * `digitalearthau.sync.submit_job module <digitalearthau.sync.rst#module-digitalearthau.sync.submit_job>`_
  * `digitalearthau.sync.test_load_dump_mismatches module <digitalearthau.sync.rst#module-digitalearthau.sync.test_load_dump_mismatches>`_
  * `digitalearthau.sync.validate module <digitalearthau.sync.rst#module-digitalearthau.sync.validate>`_
  * `Module contents <digitalearthau.sync.rst#module-digitalearthau.sync>`_
* `digitalearthau.testing package <digitalearthau.testing.rst>`_
  * `Submodules <digitalearthau.testing.rst#submodules>`_
  * `digitalearthau.testing.factories module <digitalearthau.testing.rst#module-digitalearthau.testing.factories>`_
  * `digitalearthau.testing.plugin module <digitalearthau.testing.rst#module-digitalearthau.testing.plugin>`_
  * `Module contents <digitalearthau.testing.rst#module-digitalearthau.testing>`_

Submodules
==========


digitalearthau.cleanup module
=============================

Find and clean-up datasets.

On a clean-up, a dataset is moved to a *.trash* folder, and its
reference is removed from the index.

**digitalearthau.cleanup.get_unknown_dataset_ids(index, uri)**

   Get ids of datasets in the file that have never been indexed


digitalearthau.coherence module
===============================


digitalearthau.collections module
=================================

A collection is this case is datacube-query-arguments and a folder-on-disk
that should contain the same set of datasets.

(Our sync script will compare/”sync” the two)

**class digitalearthau.collections.Collection(name, query, file_patterns, index_, unique, delete_archived_after_days, trust)**

   Bases: ``tuple``

   **constrained_file_patterns(within_path: pathlib.Path) -> List[str]**

      Constrain the file glob pattern(s) to only match datasets within the given folder.

      >>> init_nci_collections(None)
      >>> get_collection('telemetry').constrained_file_patterns(Path('/g/data/v10/repackaged'))
      ['/g/data/v10/repackaged/rawdata/0/[0-9][0-9][0-9][0-9]/[0-9][0-9]/LS*/ga-metadata.yaml']
      >>> get_collection('ls8_level1_scene').constrained_file_patterns(
      ...     Path('/g/data/v10/reprocess/ls8/level1/2016/04')
      ... )
      ['/g/data/v10/reprocess/ls8/level1/2016/04/LS*/ga-metadata.yaml']
      >>> # Constrain all the way: a specific dataset.
      >>> get_collection('telemetry').constrained_file_patterns(
      ...     Path('/g/data/v10/repackaged/rawdata/0/2016/04/LS8_SOMETHING/ga-metadata.yaml')
      ... )
      ['/g/data/v10/repackaged/rawdata/0/2016/04/LS8_SOMETHING/ga-metadata.yaml']
      >>> get_collection('ls8_level1_scene').constrained_file_patterns(Path('/g/data/some/fake/path'))
      Traceback (most recent call last):
      ...
      ValueError: Folder does not match collection 'ls8_level1_scene': /g/data/some/fake/path
      >>> # Collection has two patterns, only one matches.
      >>> get_collection('ls8_nbar_scene').constrained_file_patterns(
      ...     Path('/g/data/rs0/scenes/nbar-scenes-tmp/ls8/2015/01/output/nbar')
      ... )
      ['/g/data/rs0/scenes/nbar-scenes-tmp/ls8/2015/01/output/nbar/LS*/ga-metadata.yaml']

   **property delete_archived_after_days**

      Alias for field number 5

   **property file_patterns**

      Alias for field number 2

   **property index_**

      Alias for field number 3

   **iter_fs_paths()**

   **iter_fs_paths_within(p: pathlib.Path)**

      Iterate over all filesystem paths of this collection that are inside the given folder

   **iter_fs_uris()**

   **iter_index_uris()**

      Iter over all uris in the index of this collection.

      Both active and archived uris are returned.

   **property name**

      Alias for field number 0

   **property query**

      Alias for field number 1

   **property trust**

      Alias for field number 6

   **property unique**

      Alias for field number 4

**class digitalearthau.collections.Trust**

   Bases: ``enum.Enum``

   Which side do we trust in a sync? The disk, or the index?
   ‘None’ means don’t do anything when there’s an unknown dataset (they’ll have to be indexed elsewhere)

   ``DISK = 3``

   ``INDEX = 2``

   ``NOTHING = 1``

**digitalearthau.collections.get_collection(name: str) -> Optional[digitalearthau.collections.Collection]**

**digitalearthau.collections.get_collections() -> Iterable[digitalearthau.collections.Collection]**

**digitalearthau.collections.get_collections_in_path(p: pathlib.Path) -> Iterable[digitalearthau.collections.Collection]**

   Get any collections that may have datasets within the given path.

   >>> init_nci_collections(None)
   >>> [c.name for c in get_collections_in_path(Path('/g/data/v10/repackaged'))]
   ['telemetry']
   >>> [c.name for c in get_collections_in_path(Path('/g/data/v10/reprocess/ls8/level1/2016/04'))]
   ['ls8_level1_scene']
   >>> [c.name for c in get_collections_in_path(Path('/g/data/some/fake/path'))]
   []
   >>> [c.name for c in get_collections_in_path(Path('/g/data/rs0/scenes/nbar-scenes-tmp/ls8/2015/01/output/nbar'))]
   ['ls8_nbar_scene']
   >>> [c.name for c in get_collections_in_path(Path('/g/data/if87/datacube/002/S2_MSI_ARD/packaged/' +         '2016-07-27/S2A_OPER_MSI_ARD_TL_SGS__20160727T054920_A005719_T53KRU_N02.04'))]
   ['s2a_ard_granule']

**digitalearthau.collections.init_nci_collections(index: datacube.index.index.Index)**

**digitalearthau.collections.registered_collection_names()**


digitalearthau.duplicates module
================================

**digitalearthau.duplicates.get_dupes(index: datacube.index.index.Index, unique_fields: Iterable[datacube.model.fields.Field], product: datacube.model.DatasetType) -> Iterable[dict]**

**digitalearthau.duplicates.parse_field_expression(md: datacube.model.MetadataType, expression: str)**

**digitalearthau.duplicates.printable(val)**

**digitalearthau.duplicates.printable_dt(val)**

**digitalearthau.duplicates.printable_list(val)**

   Space separated

   (space separated list of uuids is useful for copying to use as cli args.)

**digitalearthau.duplicates.printable_none(val)**

**digitalearthau.duplicates.printable_r(val)**

**digitalearthau.duplicates.printable_uuid(val)**

**digitalearthau.duplicates.write_duplicates_csv(index: datacube.index.index.Index, collections_: Iterable[digitalearthau.collections.Collection], out_stream)**


digitalearthau.events module
============================

Event types for announcing task and dataset status changes.

See the doc for an overview:
`https://docs.google.com/document/d/1VNpK3GL1r4kbjwAO-sJ6_BMk2FSHhNnoDg4VHeylyAE/edit?usp=sharing <https://docs.google.com/document/d/1VNpK3GL1r4kbjwAO-sJ6_BMk2FSHhNnoDg4VHeylyAE/edit?usp=sharing>`_

**class digitalearthau.events.BaseMessage(timestamp, event, user, node, message)**

   Bases: ``tuple``

   **property event**

      Alias for field number 1

   **property message**

      Alias for field number 4

   **property node**

      Alias for field number 3

   **property timestamp**

      Alias for field number 0

   **property user**

      Alias for field number 2

**class digitalearthau.events.NodeMessage(hostname, pid, runtime_id)**

   Bases: ``tuple``

   **classmethod current_node() -> digitalearthau.events.NodeMessage**

   **property hostname**

      Alias for field number 0

   **property pid**

      Alias for field number 1

   **property runtime_id**

      Alias for field number 2

**class digitalearthau.events.Status**

   Bases: ``enum.Enum``

   An enumeration.

   ``ACTIVE = 4``

   ``CANCELLED = 7``

   ``COMPLETE = 5``

   ``FAILED = 6``

   ``PENDING = 3``

   ``SCHEDULED = 1``

   ``WAITING = 2``

**class digitalearthau.events.TaskEvent(timestamp, event, user, node, message, id, status, name, input_datasets, output_datasets, job_parameters, parent_id)**

   Bases: ``tuple``

   **property event**

      Alias for field number 1

   **property id**

      Alias for field number 5

   **property input_datasets**

      Alias for field number 8

   **property job_parameters**

      Alias for field number 10

   **property message**

      Alias for field number 4

   **property name**

      Alias for field number 7

   **property node**

      Alias for field number 3

   **property output_datasets**

      Alias for field number 9

   **property parent_id**

      Alias for field number 11

   **property status**

      Alias for field number 6

   **property timestamp**

      Alias for field number 0

   **property user**

      Alias for field number 2


digitalearthau.index module
===========================

**class digitalearthau.index.DatasetLite(id_: uuid.UUID, archived_time: datetime.datetime = None)**

   Bases: ``object``

   A small subset of datacube.model.Dataset.

   A “real” dataset needs a lot of initialisation: types etc, so this is easier to test with.

   We also, in this script, depend heavily on the __eq__ behaviour of this particular class (by id only), and subtle
   bugs could occur if the core framework made changes to it.

   **classmethod from_agdc(dataset: datacube.model.Dataset)**

   **property is_archived**

      Is this dataset archived?

      (an archived dataset is one that is not intended to be used by users anymore: eg. it has been
      replaced by another dataset. It will not show up in search results, but still exists in the
      system via provenance chains or through id lookup.)

      :Return type:     
         bool

**digitalearthau.index.add_dataset(index: datacube.index.index.Index, dataset_id: uuid.UUID, uri: str)**

   Index a dataset from a file uri.

   A better api should be pushed upstream to core: it currently only has a “scripts” implementation
   intended for cli use.

**digitalearthau.index.get_datasets_for_uri(index: datacube.index.index.Index, uri: str) -> Iterable[digitalearthau.index.DatasetLite]**

   Get all datasets at the given uri


digitalearthau.mdss module
==========================

**class digitalearthau.mdss.MDSSClient(project)**

   Bases: ``object``

   **classmethod is_available()**

      Is the mdss command available on this system?
      :rtype: bool

   **make_dirs(path)**

   **put(source_paths, dest_path)**

   **to_uri(path)**


digitalearthau.move module
==========================

**class digitalearthau.move.FileMover(source_path: pathlib.Path, dest_path: pathlib.Path, source_metadata_path: pathlib.Path, dest_metadata_path: pathlib.Path, dataset: datacube.model.Dataset, index: datacube.index.index.Index)**

   Bases: ``object``

   Move datasets around on the Filesystem, while keeping the DEA index up to date.

   The move is in terms of the index. Files on disk are copied, and it’s a second, later
   step to remove them from their original location.

   There are several types of Datasets we may want to move around.

   1. A single file dataset. Eg. A >>*<<.nc file with an embedded *datasets* variable containing all metadata

   2. A directory dataset. Eg. Landsat scenes. A dataset is a directory containing multiple data files,
       a >>*<<-metadata.yaml file, and potentially other files as well.

   3. A dataset is a metadata file which lives beside a data file.

   4. A dataset is a metadata file which lives separately to a data file. (Probably not managed by DEA, unable to move)

   **copy_directory(from_, dest_path, dry_run, log)**

   **copy_file(from_, to, log)**

   **classmethod evaluate_and_create(index: datacube.index.index.Index, path: pathlib.Path, dest_base_path: pathlib.Path)**

      Create a move task if this path is movable.

   **move(dry_run=True, checksum=True)**

**digitalearthau.move.move_all(index: datacube.index.index.Index, paths: Iterable[pathlib.Path], destination_base_path: pathlib.Path, dry_run=False, checksum=True)**


digitalearthau.paths module
===========================

**digitalearthau.paths.get_dataset_paths(metadata_path: pathlib.Path) -> Tuple[pathlib.Path, List[pathlib.Path]]**

   Get the base location and all files for a given dataset (specified by the metadata path)
   :param metadata_path:
   :return: (base_path, all_files)

**digitalearthau.paths.get_metadata_path(dataset_path)**

   Find a metadata path for a given input/dataset path.

   :Return type:     
      Path

**digitalearthau.paths.get_original_path(trashed_file_path)**

   For a given path in the trash, get the original pre-trash path.

   >>> str(get_original_path('/g/data/fk4/datacube/.trash/20170823/ls7/2003/something.nc'))
   '/g/data/fk4/datacube/ls7/2003/something.nc'
   >>> # Old trash structure (no second-level date folder)
   >>> str(get_original_path('/g/data/fk4/datacube/.trash-20170823/ls7/2003/something.nc'))
   '/g/data/fk4/datacube/ls7/2003/something.nc'
   >>> get_original_path('/g/data/fk4/datacube/ls7/2003/something.nc')
   Traceback (most recent call last):
   ...
   ValueError: Not a trashed location: '/g/data/fk4/datacube/ls7/2003/something.nc'

**digitalearthau.paths.get_path_dataset_id(metadata_path: pathlib.Path) -> uuid.UUID**

   Get the dataset id embedded by the given path. Die if there are multiple.
   :param metadata_path:
   :return:

**digitalearthau.paths.get_path_dataset_ids(path: pathlib.Path) -> List[uuid.UUID]**

   Get all dataset ids embedded by the given path.

   (Either a standalone metadata file or embedded in a given NetCDF)

   :raises InvalidDocException

**digitalearthau.paths.get_product_work_directory(output_product: str, time=datetime.datetime(2020, 4, 2, 5, 36, 15, 784477), task_type='create')**

   Get an NCI work directory for processing the given product.

   :Parameters:      
      * **time** – A timestamp for roughly when your job happened (or was submitted)

      * **task_type** – Informally the kind of work you’re doing on the product: create, sync, archive, …

**digitalearthau.paths.get_trash_path(file_path)**

   For a given path on lustre, get the full path to a destination trash path.

   >>> trash_path = str(get_trash_path('/g/data/fk4/datacube/ls7/2003/something.nc'))
   >>> trash_path == '/g/data/fk4/datacube/.trash/{day}/ls7/2003/something.nc'.format(day=_TRASH_DAY)
   True
   >>> get_trash_path('/scratch/unknown_location/something.nc')
   Traceback (most recent call last):
   ...
   ValueError: Unknown location: can't calculate base directory: /scratch/unknown_location/something.nc

**digitalearthau.paths.is_base_directory(d: pathlib.Path)**

   >>> is_base_directory(Path("/g/data/rs0/datacube"))
   True
   >>> is_base_directory(Path("/tmp/something"))
   False

**digitalearthau.paths.list_file_paths(path)**

   Build a list of files in the given path

**digitalearthau.paths.read_document(path: pathlib.Path) -> dict**

   Read and parse exactly one document.

**digitalearthau.paths.register_base_directory(d: Union[str, pathlib.Path])**

**digitalearthau.paths.split_path_from_base(file_path)**

   Split a dataset path into base directory and offset.

   :Return type:     
      (pathlib.Path, str)

   >>> base, offset = split_path_from_base('/g/data/fk4/datacube/ls7/2003/something.nc')
   >>> str(base)
   '/g/data/fk4/datacube'
   >>> offset
   'ls7/2003/something.nc'
   >>> base, offset = split_path_from_base('/g/data/if87/datacube/002/S2_MSI_ARD/2018-11-30/something')
   >>> str(base)
   '/g/data/if87/datacube'
   >>> offset
   '002/S2_MSI_ARD/2018-11-30/something'
   >>> split_path_from_base('/scratch/unknown_location/something.nc')
   Traceback (most recent call last):
   ...
   ValueError: Unknown location: can't calculate base directory: /scratch/unknown_location/something.nc

**digitalearthau.paths.trash_uri(uri: str, dry_run=False, log=<BoundLoggerLazyProxy(logger=None, wrapper_class=None, processors=None, context_class=None, initial_values={}, logger_factory_args=())>) -> bool**

**digitalearthau.paths.write_files(files_spec, containing_dir=None)**

   Convenience method for writing a tree of files to a temporary directory.

   (primarily indended for use in tests)

   Dict format is “filename”: “text content”

   If content is another dict, it is created recursively in the same manner.

   write_files({‘test.txt’: ‘contents of text file’})

   :Parameters:      
      **containing_dir** – Optionally specify the directory to add the files to,
      otherwise a temporary directory will be created.

   :Return type:     
      pathlib.Path

   :Returns:         
      Created temporary directory path


digitalearthau.pbs module
=========================

**class digitalearthau.pbs.Node(name, num_cores, offset, is_main)**

   Bases: ``tuple``

   **property is_main**

      Alias for field number 3

   **property name**

      Alias for field number 0

   **property num_cores**

      Alias for field number 1

   **property offset**

      Alias for field number 2

**digitalearthau.pbs.current_job_task_id() -> Optional[uuid.UUID]**

   Get a stable UUID for the current PBS job, or nothing if we don’t appear to be in one.

   >>> import mock
   >>> with mock.patch.dict(os.environ, {'PBS_JOBID': '87654321.gadi-pbs'}):
   ...     current_job_task_id()
   UUID('6c5e209a-6d56-5460-9a30-20e264492d5c')

**digitalearthau.pbs.current_pbs_job_id() -> Optional[str]**

**digitalearthau.pbs.generate_env_header(extras=None, **more_env)**

**digitalearthau.pbs.get_env(extras=None, **more_env)**

**digitalearthau.pbs.hostname()**

**digitalearthau.pbs.is_under_pbs()**

**digitalearthau.pbs.mk_exports(env)**

``digitalearthau.pbs.nodes``

**digitalearthau.pbs.parse_nodes_file(fname=None)**

**digitalearthau.pbs.pbsdsh(cpu_num, script, env=None, test_mode=False) -> subprocess.Popen**

**digitalearthau.pbs.preferred_queue_size()**

**digitalearthau.pbs.task_id_for_pbs_job(pbs_job_id: str) -> uuid.UUID**

   Get a stable UUID for the the given PBS job id. Expects the whole job name (“8894425.gadi-pbs”), not just the number).

   >>> task_id_for_pbs_job('7818401.gadi-pbs')
   UUID('47d97d2d-9aeb-5e07-8072-ebcf9424fc97')

**digitalearthau.pbs.total_cores()**

**digitalearthau.pbs.wrap_script(script)**


digitalearthau.qsub module
==========================

**class digitalearthau.qsub.HostPort(default_port=None)**

   Bases: ``click.types.ParamType``

   **convert(value, param, ctx)**

      Converts the value.  This is not invoked for values that are
      *None* (the missing value).

   ``name = 'host:port'``

**exception digitalearthau.qsub.JobSubmissionError**

   Bases: ``Exception``

**class digitalearthau.qsub.QSubLauncher(params, internal_args=None, auto_clean=None)**

   Bases: ``object``

   This class is for self-submitting as a PBS job.

   **add_internal_args(*args)**

   **build_submission(*commands: str) -> Tuple[List[str], str]**

      Get the qsub arguments and script that would be submitted, but don’t submit it.

   **clone()**

   **reset_internal_args()**

   **submit(*commands: str) -> str**

      Submit a job, returning the job_id.

      Throws JobSubmissionError on failure.

**class digitalearthau.qsub.QSubParamType**

   Bases: ``click.types.ParamType``

   **convert(value, param, ctx)**

      Converts the value.  This is not invoked for values that are
      *None* (the missing value).

   ``name = 'opts'``

**class digitalearthau.qsub.QsubRunState**

   Bases: ``object``

**class digitalearthau.qsub.TaskRunner(kind='serial', opts=None)**

   Bases: ``object``

   **set_qsize(qsize)**

   **set_workers_per_node(value)**

   **start(task_desc: digitalearthau.runners.model.TaskDescription = None)**

   **stop()**

**digitalearthau.qsub.describe_task(task)**

   Convert task to string for logging

**digitalearthau.qsub.get_current_obj(ctx=None)**

**digitalearthau.qsub.norm_qsub_params(p)**

   >>> pprint(norm_qsub_params({
   ...    'mem': 'small',
   ...    'wd': True,
   ...    'noask': True,
   ...    'nodes': 4,
   ...    'walltime': '4h',
   ...    'project': 'v10',
   ...    'queue': 'normal',
   ...    'stdout': 'test.out.txt',
   ...    'stderr': 'test.err.txt',
   ...    'umask': 33,
   ...    'name': 'staggering-fc-run',
   ... }))
   {'extra_qsub_args': [],
    'mem': '389120MB',
    'name': 'staggering-fc-run',
    'ncpus': 192,
    'noask': True,
    'project': 'v10',
    'queue': 'normal',
    'stderr': 'test.err.txt',
    'stdout': 'test.out.txt',
    'umask': 33,
    'walltime': '4:00:00',
    'wd': True}
   >>> # Default params
   >>> norm_qsub_params({})
   {'ncpus': 48, 'mem': '195584MB', 'walltime': None, 'extra_qsub_args': []}
   >>> # TODO error on unknown args? It seems to explicitly pass through (PASS_THRU_KEYS) some, but not all valid keys?
   >>> # No error currently:
   >>> # norm_qsub_params({'ubermensch': 'understood'})

**digitalearthau.qsub.normalise_mem(x)**

   >>> normalise_mem('2gb')
   2
   >>> normalise_mem('medium')
   4

**digitalearthau.qsub.normalise_walltime(x)**

   >>> normalise_walltime('4h')
   '4:00:00'
   >>> # TODO Nothing returned or errored?
   >>> normalise_walltime('4h5m')

**digitalearthau.qsub.parse_comma_args(s, valid_keys=None)**

**digitalearthau.qsub.remove_args(opt, args, n=1)**

**digitalearthau.qsub.run_tasks(tasks, executor, run_task, process_result=None, queue_size=50)**

   :Parameters:      
      * **tasks** – iterable of tasks. Usually a generator to create them as required.

      * **executor** – a datacube executor, similar to *distributed.Client* or *concurrent.futures*

      * **run_task** – the function used to run a task. Expects a single argument of one of the tasks

      * **process_result** – a function to do something based on the result of a completed task. It
        takes a single argument, the return value from *run_task(task)*

      * **queue_size** – How large the queue of tasks should be. Will depend on how fast tasks are
        processed, and how much memory is available to buffer them.

**digitalearthau.qsub.self_launch_args(*args)**

   Build tuple in the form (current_python, current_script, >>*<<args)

**digitalearthau.qsub.with_qsub_runner()**

   Will add the following options

   –parallel <int>
   –dask ‘host:port’
   –celery ‘host:port’|’pbs-launch’
   –queue-size <int>
   –qsub <qsub-params>

   Will populate variables
      qsub   - None | QSubLauncher
      runner - None | TaskRunner


digitalearthau.serialise module
===============================

Tools for conversion to/from json, jsonl, yaml.

This especially revolves around conversion of NamedTuples, as they are used in many of our
common types (events, runner model objects)

(The use of named tuples were an attempt to be a compromise between dicts and full classes.
A lot of the previous dict-based code grew unwieldy, especially as it neutered pycharm/pylint.
Normal classes are an option too, but they’d need their own serialization code regardless.)

**class digitalearthau.serialise.JsonLinesWriter(file_obj)**

   Bases: ``object``

   Stream events (or any Namedtuple) to a file in JSON-Lines format.

   **write_item(item)**

**class digitalearthau.serialise.MultilineString**

   Bases: ``str``

   A string that will be represented preserved in multi-line format in yaml.

**exception digitalearthau.serialise.SerialisationError**

   Bases: ``Exception``

**digitalearthau.serialise.as_string_representer(dumper, data)**

   :Return type:     
      yaml.nodes.Node

**digitalearthau.serialise.dict_to_type(o, expected_type)**

   Try to parse the given dict (from json/etc) into the given NamedTuple.

   TODO: Doesn’t handle indirectly embedded NamedTuples, such as within a list, or Optionals/Unions/etc
   (It’s currently only used for simple cases, not complex hierarchies)

   >>>
   >>> Status.ACTIVE == dict_to_type('active', expected_type=Status)
   True
   >>> dict_to_type('eating', expected_type=Status)
   Traceback (most recent call last):
   ...
   digitalearthau.serialise.SerialisationError: Unknown field EATING for Status. Expected one of ...
   >>> # More tests in test_serialise.py

**digitalearthau.serialise.dump_document(path: pathlib.Path, obj, allow_unsafe=False)**

   Write the given object to a file (json/yaml), in readable/indented format

   The format is chosen based on the file suffix.

**digitalearthau.serialise.dump_structure(path: pathlib.Path, obj)**

   Dump NamedTuples and other simple objects to a yaml/json document

**digitalearthau.serialise.literal_presenter(dumper, data)**

**digitalearthau.serialise.load_structure(path: pathlib.Path, expected_type)**

   Load the expected NamedTuple (with type hints) from a yaml/json

   :Parameters:      
      **expected_type** – the class/type you expect to get back.

**digitalearthau.serialise.simplify_obj(obj)**

   Make common types serialisable as json/yaml/whatever.

**digitalearthau.serialise.to_lenient_json(o, compact=False, *args, **kwargs)**

   Convert an object to json, supporting a few more common data types (Paths, UUID).

   Will always return a value (falling back to repr() rather than throw an unsupported object exception). This
   is intended for cases such as logs where you always want output (need reliability).

   Readable, indented, by default. Use compact=True for single-line output like jsonl

   >>> to_lenient_json([1, 2], compact=True)
   '[1, 2]'
   >>> to_lenient_json({'a': 1})
   '{\n    "a": 1\n}'
   >>> # Sets and paths
   >>> to_lenient_json({pathlib.Path('/tmp')}, compact=True)
   '["/tmp"]'
   >>> to_lenient_json(uuid.UUID('b6bf8ff5-99e6-4562-87b4-cbe6549335e9'))
   '"b6bf8ff5-99e6-4562-87b4-cbe6549335e9"'

**digitalearthau.serialise.type_to_dict(o)**

   Convert a named tuple and all of its directly-embedded named tuples to dicts/etc suitable for json/yaml

   TODO: Doesn’t handle indirectly embedded NamedTuples, such as within a list.
   (It’s currently only used for simple cases, not complex hierarchies)

   >>> type_to_dict(Status.ACTIVE)
   'active'
   >>> # More tests in test_serialise.py


digitalearthau.stacker module
=============================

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

**digitalearthau.stacker.estimate_job_size(num_tasks)**

   Translate num_tasks to number of nodes and walltime

**digitalearthau.stacker.make_tag(task_desc: digitalearthau.runners.model.TaskDescription)**


digitalearthau.system module
============================

**digitalearthau.system.init_dea(index: datacube.index.index.Index, with_permissions: bool, with_eo1: bool = True, with_eo3: bool = True, log_header=<function print_header>, log=<function print_>)**

   Create or update a DEA configured ODC instance.

**digitalearthau.system.print_(msg)**

**digitalearthau.system.print_header(msg)**


digitalearthau.test_archive module
==================================

**digitalearthau.test_archive.do_an_archive()**


digitalearthau.test_env module
==============================

Set up and tear down test database environments at the NCI.

**digitalearthau.test_env.as_dict(local_config)**

   Convert the default environment of the configuration into a *dict*.

**digitalearthau.test_env.collect_uris(prod_index, products, expressions)**

   Collect all URIs of datasets from products
   matching search expressions.

**digitalearthau.test_env.expression_parser(ctx, param, value)**

   Parse query expressions like ``datacube-core``.

**digitalearthau.test_env.index_uris(test_index, uris, rules)**

   Index the URIs into the test database.

**digitalearthau.test_env.load_config(config_file, env=None)**

   Load configuration from file.

**digitalearthau.test_env.migrate(test_db, prod_db, products, expressions)**

   Migrate datasets from source database to target database.
   Supports query expressions like ``datacube``.
   Additionally, multiple products may be specified with
   multiple ``--product`` options.

**digitalearthau.test_env.normalize_uri(uri)**

   Remove the ‘`file:// <file://>`_’ prefix from URIs.

**digitalearthau.test_env.psql_command(command, local_config, maintenance_db='postgres')**

   Feed ``command`` to the PostgreSQL server specified in ``local_config``.

**digitalearthau.test_env.run_shell(*args, **kwargs)**

   Subprocess with I/O done in the UTF-8 encoding.

**digitalearthau.test_env.setup(config, init_users)**

   Setup a test database environment.

**digitalearthau.test_env.teardown(config)**

   Teardown a test database environment.


digitalearthau.test_paths module
================================

**digitalearthau.test_paths.test_get_data_paths_netcdf()**

**digitalearthau.test_paths.test_get_data_paths_package()**

**digitalearthau.test_paths.test_get_data_paths_s2_ard_package()**

**digitalearthau.test_paths.test_get_data_paths_sibling()**

**digitalearthau.test_paths.test_list_file_paths()**


digitalearthau.test_pbs module
==============================

**digitalearthau.test_pbs.test_env()**

**digitalearthau.test_pbs.test_is_under_pbs()**

**digitalearthau.test_pbs.test_pbs_hostname()**

**digitalearthau.test_pbs.test_script()**


digitalearthau.test_qsub module
===============================

**digitalearthau.test_qsub.test_celery_success_to_task(input_json: str, expected_events: List[digitalearthau.events.TaskEvent])**

**digitalearthau.test_qsub.test_norm_qsub_params()**

**digitalearthau.test_qsub.test_parse_args()**

**digitalearthau.test_qsub.test_remove_args()**


digitalearthau.test_serialise module
====================================

**digitalearthau.test_serialise.test_dump_load_task_structure(tmpdir)**

**digitalearthau.test_serialise.test_roundtrip()**


digitalearthau.uiutil module
============================

**class digitalearthau.uiutil.CleanConsoleRenderer(pad_event=25)**

   Bases: ``structlog.dev.ConsoleRenderer``

**digitalearthau.uiutil.init_logging(output_file=None)**

   Setup structlog for structured logging output.

   Note:

   ..

      * structured logging (here) defaults to stdout

      * “unstructured” text logging (eg. datacube core) defaults to stderr

   This is because the former is treated as the actual outputs of the scripts we run: something you may pipe
   into another program. The unstructured logs are purely informational.


digitalearthau.utils module
===========================

**digitalearthau.utils.simple_object_repr(o)**

   Calculate a possible repr() for the given object using the class name and all __dict__ properties.

   eg. MyClass(prop1=’val1’)

   It will call repr() on property values too, so beware of circular dependencies.

**digitalearthau.utils.wofs_fuser(dest, src)**

   Fuse two WOfS water measurements represented as >>`<<ndarray`s.


Module contents
===============
