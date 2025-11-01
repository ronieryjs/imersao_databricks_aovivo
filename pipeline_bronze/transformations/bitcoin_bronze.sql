CREATE OR REFRESH STREAMING TABLE bitcoin
TBLPROPERTIES("quality" = "bronze") 
AS
SELECT *
FROM cloud_files(
  '/Volumes/lakehouse/raw_public/coinbase/coinbase/bitcoin_spot/',
  'json',
  MAP(
      'CloudFiles.includeExistingFiles', 'false',
      'CloudFiles.inferColumnTypes', 'true',
      'CloudFiles.schemaEvolutionMode', 'addNewColumns'
  )
);