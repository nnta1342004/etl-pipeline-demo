from airflow.decorators import dag, task
from datetime import datetime, timedelta

@dag(
    dag_id="example_branching_dag",
    description="Example DAG to practice",
    start_date=datetime(2025, 8, 5),  
    schedule='@daily', 
    catchup=False,
    default_args={
        "owner": "airflow",
        "retries": 1,
        "retry_delay": timedelta(minutes=5),
    },
    tags=["example", "branching", "test"]
)
def branching_example_with_tasks():
    """
    Main DAG function that defines the workflow structure.
    Uses Airflow's TaskFlow API (@task decorator) for cleaner code.
    """
    @task()
    def task_a():
        print("* Task A started and completed")
        return "Task A completed"
    
    @task()
    def task_c():
        print("* Task C started and completed (run parallel with B after A)")
        return "Task C completed"
    
    @task()
    def task_b():
        print("* Task B started and completed (run parallel with C after A)")
        return "Task B completed"

    @task()
    def task_d():
        print("* Task D started and completed (run after B and C)")
        return "Task D completed"

    # Define the flow
    a = task_a()
    c = task_c()
    b = task_b()
    d = task_d()

    a >> [c, b] >> d

dag = branching_example_with_tasks()