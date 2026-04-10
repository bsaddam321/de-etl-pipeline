#!/bin/bash
set -e

PROJECT="de-etl-pipeline"
mkdir $PROJECT && cd $PROJECT

touch README.md .env.example requirements.txt

mkdir -p .github/workflows
touch .github/workflows/lint.yml

mkdir -p infra/iam infra/ec2 infra/cloudwatch
touch infra/iam/airflow_ec2_role.json
touch infra/iam/lambda_role.json
touch infra/iam/glue_role.json
touch infra/iam/README.md
touch infra/ec2/airflow_setup.sh
touch infra/cloudwatch/lambda_alarm.json
touch infra/cloudwatch/glue_alarm.json
touch infra/cloudwatch/ec2_dashboard.json

mkdir -p airflow/dags airflow/plugins
touch airflow/dags/accounts_pipeline.py
touch airflow/dags/sales_pipeline.py
touch airflow/dags/marketing_pipeline.py
touch airflow/plugins/sns_notify_callback.py

mkdir -p ingestion
touch ingestion/base_extractor.py
touch ingestion/api_extractor.py
touch ingestion/sftp_extractor.py
touch ingestion/sql_extractor.py
touch ingestion/s3_uploader.py

mkdir -p lambda/s3_event_router/tests
touch lambda/s3_event_router/handler.py
touch lambda/s3_event_router/requirements.txt
touch lambda/s3_event_router/tests/test_handler.py

mkdir -p glue/crawlers glue/jobs/common
touch glue/crawlers/accounts_crawler.json
touch glue/crawlers/sales_crawler.json
touch glue/crawlers/marketing_crawler.json
touch glue/jobs/common/utils.py
touch glue/jobs/accounts_transform.py
touch glue/jobs/sales_transform.py
touch glue/jobs/marketing_transform.py

mkdir -p redshift/ddl redshift/views
touch redshift/ddl/accounts_schema.sql
touch redshift/ddl/sales_schema.sql
touch redshift/ddl/marketing_schema.sql
touch redshift/views/accounts_dashboard_vw.sql
touch redshift/views/sales_kpi_vw.sql
touch redshift/views/marketing_funnel_vw.sql

mkdir -p messaging
touch messaging/sqs_config.json
touch messaging/sns_config.json

mkdir -p tests/ingestion tests/glue
touch tests/ingestion/test_api_extractor.py
touch tests/glue/test_accounts_transform.py
touch tests/conftest.py

mkdir -p docs
touch docs/real_world_challenges.md
touch docs/incremental_load_strategy.md
touch docs/pipeline_runbook.md

find . -type d -empty -exec touch {}/.gitkeep \;

cat > .gitignore << 'EOF'
.env
__pycache__/
*.pyc
.venv/
*.egg-info/
.DS_Store
EOF

echo "Folder structure created successfully."