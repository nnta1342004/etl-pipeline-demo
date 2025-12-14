from airflow.decorators import dag, task
from airflow.operators.python_operator import PythonOperator
from airflow.utils.task_group import TaskGroup
from datetime import datetime, timedelta
from sqlalchemy import create_engine
from postgresql_operator import PostgresOperators

# Import task from folder 'dag'
from dags.extract import extract_from_source


# Default arguments for DAG 
default_args = {
    'owner': 'airflow',
    'start_date': datetime(2025, 8, 5),
    'email_on_failure': False,
    'email_on_retry': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5), 
}

# === Define DAG ===
with DAG(
    dag_id='ecommerce_etl_pipeline',
    description='An end-to-end ecommerce ETL pipeline using Airflow and Postgres',
    default_args=default_args,
    schedule='@daily',
    catchup=False
) as dag:

    # Define your ETL tasks here
    
    # Task Extract
    with TaskGroup("extract") as extract_group:
        extract_task = PythonOperator(
            task_id='extract_from_source',
            python_callable=extract_from_source,
            provide_context=True,
        )

    pass  # remove after adding your tasks