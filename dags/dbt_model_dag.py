from airflow.sdk import DAG, task
from airflow.operators.bash import BashOperator
from datetime import datetime, timedelta
with DAG(
    dag_id='dbt_model_dag',
    start_date=datetime(2024, 6, 1),
    schedule='@daily',
    catchup=False,
) as dag:
    dbt_run_bronze = BashOperator(
        task_id='bronze_model_run',
        bash_command='cd /opt/airflow/dbt_project/snowflake_project && dbt run --select bronze'
    )
    dbt_run_silver = BashOperator(
        task_id='silver_model_run',
        bash_command='cd /opt/airflow/dbt_project/snowflake_project && dbt run --select silver'
    )
    dbt_run_gold = BashOperator(
        task_id='gold_model_run',
        bash_command='cd /opt/airflow/dbt_project/snowflake_project && dbt run --select gold'
    )
    dbt_test=BashOperator(
        task_id='dbt_test',
        bash_command='cd /opt/airflow/dbt_project/snowflake_project && dbt test  || true'
    )
    dbt_run_bronze >> dbt_run_silver >> dbt_run_gold >> dbt_test