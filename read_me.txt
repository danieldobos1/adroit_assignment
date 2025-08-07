READ 

1. For fields that I believe would cause issues as nulls I have  dropped the whole row. Another option would be to use dummy values instead of dropping the rows(if that makes sense architecturally)

I chose to use a predefined schema to ingest the data, this is the most fault tolerant way of ingesting data and ensures data types are enforced.


2. I chose agg for this specific use case, another way of approaching it would be to use spark.sql('') if you do not want to get verbose with pyspark (which might sometimes be the case with complicated aggregations or when.otherwise clauses)

For the first 2 use cases, the approach would scale well. The cross join used in the third use case might cause some issues, creating a huge amount of rows, so we might need to chose a memory optimized clsuter for example.


3. It s a standard snowflake model for a DWH. All of the slowly changing details are kept in separate dimensions and would be joined later by an analyst if needed. This is used so that memory is optimized (a long product description would not appear 5 million times in a fact, just once in the dimension)

The key design decision was to include the price in the fact. This is usually the case with schemas that handle transactions because the price is extremely volatile and can change many times depending on factors that are not evident to us.

4.One way of optimizing the pipeline would be to include partitioning on daily dates ( if new data comes daily)
or to consider using a merge statements if daily we ve also got old and new records (so that we avoid a full overwrite each time)
 The format I would use would be delta. It has the advantages of being quick like parquet, being build on top of it,
 but also has history you can travel to and takes advantage of ACID properties so you can build a proper DWH

patitioning can be used to avoid expensive shuffles, working with batches for very big tables, forcing broadcasts, removing UDF'scale


4. Simple tests can be declared in the schema.yml, which we have done for this model.

DBT offer a 'proper' way of developing using SQL, because all of the data transformations are done in sql and they are also version controlled.
It also offers the capability of testing which was an issue with SQL only workflows, takes advantage of its modular design with references and creates automatic lineages.

In my personal opinion and from my past experiences, I feel like Databricks with Unity Catalog can be a 'perfect' environment by itself.
It has automatic lineage, can also be consider modular and can be version controled.

However, in snowflake it can definitely be extremely useful by providing lineage and replacing verbose stored procedures to handle tranformations.







