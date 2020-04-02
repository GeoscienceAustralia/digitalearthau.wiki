
Dea-Coherence
*************


dea-coherence
=============

Find problem datasets using the index.

* Datasets with no active locations (can be archived with –archive-locationless)

* Datasets whose ancestors have been archived. (perhaps they’ve been reprocessed?)

Intended to be used after running sync: when filesystem and index is consistent. Ideally
you’ve synced the ancestor collections too.

(the sync tool cannot do these checks “live”, as we don’t know how many locations there are of a dataset
until the entire folder has been synced, and ideally the ancestors synced too.)

EXPRESSIONS

Select datasets using [EXPRESSIONS] to filter by date, product type,
spatial extents or other searchable fields.

FIELD = VALUEFIELD in DATE-RANGEFIELD in [START, END]

DATE-RANGE is one of YYYY, YYYY-MM or YYYY-MM-DDSTART and END can be either numbers or dates

FIELD: x, y, lat, lon, time, product, …

eg. ‘time in [1996-01-01, 1996-12-31]’

‘time in 1996’‘lon in [130, 140]’ ‘lat in [-40, -30]’product=ls5_nbar_albers

.. code-block:: shell

   dea-coherence [OPTIONS] [EXPRESSIONS]...

-[ Options ]-

``--check-locationless, --no-check-locationless``

   Check any datasets without locations. (Off by default)

``--archive-locationless``

   Archive datasets with no active locations (forces –check-locationless) (Off by default)

``--check-ancestors``

   Check if ancestor/source datasets are still active/valid. (Off by default)

``--check-siblings``

   Check if ancestor datasets have other children of the same type (they may be duplicates). (Off by default)

``--archive-siblings``

   Archive sibling datasets (forces –check-ancestors). (Off by default).

``-C, --test-dc-config <test_dc_config>``

   Custom datacube config file (testing purpose only)

-[ Arguments ]-

``EXPRESSIONS``

   Optional argument(s)
