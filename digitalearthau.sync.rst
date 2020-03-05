
digitalearthau.sync package
***************************


Submodules
==========


digitalearthau.sync.differences module
======================================

**class digitalearthau.sync.differences.ArchivedDatasetOnDisk(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``digitalearthau.sync.differences.Mismatch``

   A dataset on disk is archived in the index.

**class digitalearthau.sync.differences.DatasetNotIndexed(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``digitalearthau.sync.differences.Mismatch``

   A dataset on the filesystem is not in the index.

**class digitalearthau.sync.differences.InvalidDataset(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``digitalearthau.sync.differences.Mismatch``

   An error was returned from validation

**class digitalearthau.sync.differences.LocationMissingOnDisk(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``digitalearthau.sync.differences.Mismatch``

   The dataset is no longer at the given location.

   (Note that there may still be a file at the location, but it is not this dataset)

**class digitalearthau.sync.differences.LocationNotIndexed(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``digitalearthau.sync.differences.Mismatch``

   An existing dataset has been found at a new location.

**class digitalearthau.sync.differences.Mismatch(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``object``

   A mismatch between index and filesystem.

   See the implementations for different types of mismataches.

   **static from_dict(row: dict)**

   **to_dict()**

**class digitalearthau.sync.differences.UnreadableDataset(dataset: Optional[digitalearthau.index.DatasetLite], uri: str)**

   Bases: ``digitalearthau.sync.differences.Mismatch``

   An error was returned when reading a dataset.

   We can’t currently easily separate whether this is a temporary system/disk error or an actual corrupt dataset.

**digitalearthau.sync.differences.mismatches_from_file(path: pathlib.Path)**

   Load mismatches from a json lines file


digitalearthau.sync.fixes module
================================

**digitalearthau.sync.fixes.do_index_missing(mismatch: digitalearthau.sync.differences.Mismatch, index: datacube.index.index.Index)**

**digitalearthau.sync.fixes.do_trash_archived(mismatch: digitalearthau.sync.differences.Mismatch, index: datacube.index.index.Index, min_age_hours: int)**

**digitalearthau.sync.fixes.do_trash_missing(mismatch: digitalearthau.sync.differences.Mismatch, index: datacube.index.index.Index)**

**digitalearthau.sync.fixes.do_update_locations(mismatch: digitalearthau.sync.differences.Mismatch, index: datacube.index.index.Index)**

**digitalearthau.sync.fixes.fix_mismatches(mismatches: Iterable[digitalearthau.sync.differences.Mismatch], index: datacube.index.index.Index, index_missing=False, trash_missing=False, trash_archived=False, min_trash_age_hours=72, update_locations=False, pre_fix: Callable[digitalearthau.sync.differences.Mismatch, None] = None)**


digitalearthau.sync.scan module
===============================

**digitalearthau.sync.scan.build_pathset(collection: digitalearthau.collections.Collection, cache_path: pathlib.Path = None, log=<BoundLoggerLazyProxy(logger=None, wrapper_class=None, processors=None, context_class=None, initial_values={}, logger_factory_args=())>) -> dawg.CompletionDAWG**

   Build a combined set (in dawg form) of all dataset paths in the given index and filesystem.

   Optionally use the given cache directory to cache repeated builds.

**digitalearthau.sync.scan.cache_is_too_old(path)**

**digitalearthau.sync.scan.mismatches_for_collection(collection: digitalearthau.collections.Collection, cache_folder: pathlib.Path, uri_prefix='file:///', workers=2, work_chunksize=30) -> Iterable[digitalearthau.sync.differences.Mismatch]**

   Compare the given index and filesystem contents, yielding Mismatches of any differences.

**digitalearthau.sync.scan.query_name(query: Mapping[str, Any]) -> str**

   Get a string name for the given query args.

   >>> query_name({'product': 'ls8_level1_scene'})
   'product_ls8_level1_scene'
   >>> query_name({'metadata_type': 'telemetry'})
   'metadata_type_telemetry'
   >>> query_name({'a': '1', 'b': 2, 'c': '"3"'})
   'a_1-b_2-c_3'


digitalearthau.sync.submit_job module
=====================================

**class digitalearthau.sync.submit_job.SyncSubmission(cache_folder: str, project='v10', queue='normal', dry_run=False, verbose=True, workers=4)**

   Bases: ``object``

   **submit(task: digitalearthau.sync.submit_job.Task, output_file: pathlib.Path, error_file: pathlib.Path, job_name: str, require_job_id: Optional[str]) -> Tuple[str, List]**

   **warm_cache(tasks: Iterable[digitalearthau.sync.submit_job.Task])**

**class digitalearthau.sync.submit_job.Task(input_paths: List[pathlib.Path], dataset_count: int)**

   Bases: ``object``

   **property collection**

   **resolve_path(pattern: str) -> pathlib.Path**

**digitalearthau.sync.submit_job.get_collection(tile_path: pathlib.Path) -> digitalearthau.collections.Collection**

   Get the collection that covers the given path

**digitalearthau.sync.submit_job.group_tasks(tasks: List[digitalearthau.sync.submit_job.Task], maximum) -> List[digitalearthau.sync.submit_job.Task]**

   >>> collections._add(collections.Collection('test', {}, ['/test/*'], ()))
   >>> two = [Task(['/test/a', '/test/b'], 3), Task(['/test/c'], 2)]
   >>> group_tasks(two, maximum=2)
   [Task(['/test/a', '/test/b'], 3), Task(['/test/c'], 2)]
   >>> group_tasks(two, maximum=1)
   [Task(['/test/a', '/test/b', '/test/c'], 5)]

**digitalearthau.sync.submit_job.uniq_counts(paths: Iterable[T]) -> List[Tuple[T, int]]**

   Group unique items, retuning them with a count of instances.

   >>> uniq_counts([])
   []
   >>> uniq_counts(['a'])
   [('a', 1)]
   >>> uniq_counts(['a', 'b', 'b'])
   [('a', 1), ('b', 2)]


digitalearthau.sync.test_load_dump_mismatches module
====================================================

**digitalearthau.sync.test_load_dump_mismatches.test_load_dump_mismatch()**

**digitalearthau.sync.test_load_dump_mismatches.test_load_from_file()**


digitalearthau.sync.validate module
===================================

**digitalearthau.sync.validate.validate_dataset(md_path: pathlib.Path, log: logging.Logger)**

**digitalearthau.sync.validate.validate_image(file: pathlib.Path, log: logging.Logger, compliance_check=False)**


Module contents
===============

Sync a datacube index to a folder of datasets on disk.

Locations will be added/removed according to whether they’re on disk, extra datasets will be indexed, etc.

**digitalearthau.sync.get_mismatches(cache_folder: str, collection_specifiers: Iterable[str], input_file: str, job_count: int)**

**digitalearthau.sync.resolve_collections(collection_specifiers: Iterable[str]) -> List[Tuple[digitalearthau.collections.Collection, str]]**

   >>> cs.init_nci_collections(None)
   >>> [(c.name, p) for c, p in resolve_collections(['ls8_level1_scene'])]
   [('ls8_level1_scene', 'file:///')]
   >>> [(c.name, p) for c, p in resolve_collections(['/g/data/v10/repackaged/rawdata/0/2015'])]
   [('telemetry', 'file:///g/data/v10/repackaged/rawdata/0/2015')]
   >>> [(c.name, p) for c, p in resolve_collections(['/g/data/v10/reprocess/ls7/level1'])]
   [('ls7_level1_scene', 'file:///g/data/v10/reprocess/ls7/level1')]
   >>> level1_folder_match = resolve_collections(['/g/data/v10/reprocess'])
   >>> sorted(c.name for c, p in level1_folder_match)
   ['ls5_level1_scene', 'ls7_level1_scene', 'ls8_level1_scene']
   >>> set(p for c, p in level1_folder_match)
   {'file:///g/data/v10/reprocess'}
   >>> resolve_collections(['/some/fake/path'])
   Traceback (most recent call last):
   ...
   ValueError: Matches no collections: '/some/fake/path'
   >>> # Just the prefix, not the whole complete folder name
   >>> [(c.name, p) for c, p in resolve_collections(['/g/data/v10/repackaged/rawdata/0/20'])]
   Traceback (most recent call last):
   ...
   ValueError: Matches no collections: '/g/data/v10/repackaged/rawdata/0/20'
