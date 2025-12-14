from airflow.decorators import dag, task
from airflow.operators.python_operator import PythonOperator
from datetime import datetime, timedelta
from sqlalchemy import create_engine
from postgresql_operator import PostgresOperators

def extract_from_source(**kwargs):
    """
    Extract data from source PostgreSQL database (olist_source_db)
    and load into staging schema in warehouse database (olis_warehouse).
    
    You must create 2 Airflow connections:
        - postgres_source
        - postgres_warehouse
    """
    
    print("* Create Operator")
    source_operator = PostgresOperators('postgres_source')
    staging_operator = PostgresOperators('postgres_warehouse')
    
    tables = [
        'customers', 'geolocation', 'orders', 'products', 'sellers',
        'order_items', 'order_payments', 'order_reviews',
        'product_category_name_translation'
    ]
    
    print('* Start extraction')
    
    for table in tables:
        df = source_operator.read_table(table)  
        
        staging_operator.save_data_to_postgres(  
            df,
            f"stg_{table}",
            schema='staging',
            if_exists='append'
        )
        
        print(f"* Extracted and loaded: {table}")

    print("* Extract successfully")
 