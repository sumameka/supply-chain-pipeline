create database if not exists flowbridge_prod_db
comment = 'flowbridge prodelopment database';

create database if not exists flowbridge_prod_db
comment = 'flowbridge production database';

delete database flowbridge_prod_db;

DROP DATABASE IF EXISTS flowbridge_prod_db;


create schema if not exists flowbridge_prod_db.bronze_sch
comment = 'Raw Ingestion Layer';

create schema if not exists flowbridge_prod_db.silver_sch
comment = 'Transformation Layer';

create schema if not exists flowbridge_prod_db.gold_sch
comment = 'Aggregation Layer';

create schema if not exists flowbridge_prod_db.serving_sch
comment = 'Serving Layer';


create schema if not exists flowbridge_prod_db.bronze_sch
comment = 'Raw Ingestion Layer';

create schema if not exists flowbridge_prod_db.silver_sch
comment = 'Transformation Layer';

create schema if not exists flowbridge_prod_db.gold_sch
comment = 'Aggregation Layer';

create schema if not exists flowbridge_prod_db.serving_sch
comment = 'Serving Layer';

---------------------------------------warehouses-----------------------
create warehouse if not exists flowbridge_pipeline_wh
warehouse_size = 'x-small'
auto_suspend = 60
auto_resume = true
comment = 'pipelines workloads Ingestion + tranformation';


create warehouse if not exists flowbridge_analytics_wh
warehouse_size = 'x-small'
auto_suspend = 60
auto_resume = true
comment = 'pipelines workloads steamlit + data sharing';




----------------------------------------resource monitors

CREATE OR REPLACE RESOURCE MONITOR flowbridge_pipeline_rm
    WITH CREDIT_QUOTA = 20
    FREQUENCY = MONTHLY
    START_TIMESTAMP = IMMEDIATELY
    TRIGGERS
        ON 75 PERCENT DO NOTIFY
        ON 90 PERCENT DO NOTIFY
        ON 100 PERCENT DO SUSPEND;

CREATE OR REPLACE RESOURCE MONITOR flowbridge_analytics_rm
    WITH CREDIT_QUOTA = 20
    FREQUENCY = MONTHLY
    START_TIMESTAMP = IMMEDIATELY
    TRIGGERS
        ON 75 PERCENT DO NOTIFY
        ON 90 PERCENT DO NOTIFY
        ON 100 PERCENT DO SUSPEND;


alter warehouse flowbridge_pipeline_wh set resource_monitor = flowbridge_pipeline_rm;

alter warehouse flowbridge_analytics_wh set resource_monitor = flowbridge_pipeline_rm;

---------------------------------------------------------------------------------------------

use role sysadmin;

grant execute task on account to role sysadmin;

grant usage on warehouse flowbridge_pipeline_wh to role sysadmin;
grant usage on warehouse flowbridge_analytics_wh to role sysadmin;

grant all privileges on database flowbridge_dev_db to role sysadmin;
grant all privileges on database flowbridge_prod_db to role sysadmin;


grant all privileges on all schemas in database flowbridge_dev_db to role sysadmin;

grant all privileges on all schemas in database flowbridge_prod_db to role sysadmin;


show resource monitors;