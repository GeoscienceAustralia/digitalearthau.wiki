
Command Line Tools
******************


dea-coherence
=============

Find problem datasets using the index.

* Datasets with no active locations (can be archived with –archive-locationless)

* Datasets whose ancestors have been archived. (perhaps they’ve been reprocessed?)

Intended to be used after running sync: when filesystem and index is consistent. Ideally
you’ve synced the ancestor collections too.

(the sync tool cannot do these checks “live”, as we don’t know how many locations there are of a dataset
until the entire folder has been synced, and ideally the ancestors synced too.)
TODO: This could be merged into it as a post-processing step, although it’s less safe than sync if
TODO: the index is being updated concurrently by another

Search Expressions——————

Select data using multiple [EXPRESSIONS] to limit by date, product type,
spatial extent and other searchable fields.

Specify either an Equals Expression with param=value, or a Range
Expression with less<param<greater. Numbers or Dates are supported.

Searchable fields include: x, y, time, product and more.

NOTE: Range expressions using <,> symbols should be escaped with ‘’, otherwise
the shell will try to interpret them.

eg. ‘time in [1996-01-01, 1996-12-31]’

‘lon in [130, 140]’ ‘lat in [-40, -30]’product=ls5_nbar_albers

or (deprecated) ‘1996-01-01 < time < 1996-12-31’

.. code-block:: shell

   dea-coherence [OPTIONS] [EXPRESSIONS]...

-[ Options ]-

``--check-locationless, --no-check-locationless``

   Check any datasets without locations

``--archive-locationless``

   Archive datasets with no active locations (forces –check-locationless)

``--check-ancestors``

   Check if ancestor/source datasets are still active/valid

``--check-siblings``

   Check if ancestor datasets have other children of the same type (they may be duplicates)

``--archive-siblings``

   Archive sibling datasets (forces –check-ancestors)

``-C, --test-dc-config <test_dc_config>``

   Custom datacube config file (testing purpose only)

-[ Arguments ]-

``EXPRESSIONS``

   Optional argument(s)

..

   ‘dea-clean = digitalearthau.cleanup:cli’,
   ‘dea-coherence = digitalearthau.coherence:main’,
   ‘dea-duplicates = digitalearthau.duplicates:cli’,
   ‘dea-harvest = digitalearthau.harvest.iso19115:main’,
   ‘dea-move = digitalearthau.move:cli’,
   ‘dea-submit-ingest = digitalearthau.submit.ingest:cli’,
   ‘dea-submit-ncmler = digitalearthau.submit.ncmler:cli’,
   ‘dea-submit-sync = digitalearthau.sync.submit_job:main’,
   ‘dea-sync = digitalearthau.sync:cli’,
   ‘dea-stacker = digitalearthau.stacker:cli’,
   ‘dea-system = digitalearthau.system:cli’,
   ‘dea-test-env = digitalearthau.test_env:cli’,
