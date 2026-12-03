-- liquibase formatted sql
-- changeset carto:update_db_carto-2.0.0-2.0.1.sql
-- preconditions onFail:MARK_RAN onError:WARN
-- comment The pictograms of the data layers are public images of lutece-core (/image?resource_type=public_image_resource), served only
-- comment when their file has the origin publicImageFileStoreProvider. The files already referenced as a pictogram
-- comment (carto_data_layer_map_template.icon_image) are reclassified, by reference only, never by their name. The files stored before
-- comment core 7.0.7 (bases migrated from V7) have no origin and are reclassified too. Only image files are reclassified: a key that
-- comment would point to another kind of file is left as it is. Run again, it changes nothing.
UPDATE core_file SET origin = 'publicImageFileStoreProvider'
WHERE ( origin = 'defaultDatabaseFileStoreProvider' OR origin IS NULL )
  AND mime_type LIKE 'image/%'
  AND CONCAT( id_file, '' ) IN ( SELECT icon_image FROM carto_data_layer_map_template WHERE icon_image IS NOT NULL AND icon_image <> '' );
