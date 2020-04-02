
Dea-Duplicates
**************


dea-duplicates
==============

Find duplicate datasets for a collection.

(eg. if a dataset has been reprocessed but both versions are indexed and active)

This uses the unique fields defined in a collection to try to group them.

Note that this is really a prototype: it won’t report all duplicates as the unique fields aren’t good enough.

..

   * Scenes group by “day” not “solar day”

   * Tiled products should be grouped by tile_index, but it’s not in the metadata.

.. code-block:: shell

   dea-duplicates [OPTIONS] [[telemetry|ls8_level1_scene|ls7_level1_scene|ls5_lev
                  el1_scene|ls5_nbart_scene|ls7_nbart_scene|ls8_nbart_scene|ls5_n
                  bar_scene|ls7_nbar_scene|ls8_nbar_scene|ls5_pq_scene|ls7_pq_sce
                  ne|ls8_pq_scene|ls5_pq_legacy_scene|ls7_pq_legacy_scene|ls8_pq_
                  legacy_scene|wofs_albers|ls5_pq_albers|ls7_pq_albers|ls8_pq_alb
                  ers|ls5_nbar_albers|ls7_nbar_albers|ls8_nbar_albers|ls5_nbart_a
                  lbers|ls7_nbart_albers|ls8_nbart_albers|ls5_fc_albers|ls7_fc_al
                  bers|ls8_fc_albers|pq_count_summary|pq_count_annual_summary|s2a
                  _ard_granule|s2b_ard_granule|s2a_level1c_granule|s2b_level1c_gr
                  anule|landsat_barest_earth]]...

-[ Options ]-

``--version``

``-v, --verbose``

   Use multiple times for more verbosity

``--log-file <log_file>``

   Specify log file

``-E, --env <env>``

``-C, --config, --config_file <config>``

``--log-queries``

   Print database queries.

``-a, --all_``

-[ Arguments ]-

``COLLECTIONS_``

   Optional argument(s)
