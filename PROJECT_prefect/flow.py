
import sys
import prefect
from prefect import flow, task, get_run_logger

from prefect.deployments import run_deployment
import logging
import asyncio
from prefect.client.orion import get_client


logger = logging.getLogger(__name__)

@flow(cache_result_in_memory=True)
def first_flow(name: str):
    logger = get_run_logger()

    name  = log_task(name)

    logger.info(f'COMPLTED RUN')
    
    return name 

@task
def log_task(name):
    logger = get_run_logger()
    return {'kevin' : 'lin'}


def run_flow_from_deployment(flow_name, params):
    client = get_client()
    # deployment  = client.read_deployment_by_name(flow_name) ; print(deployment)

    flow_run = run_deployment(
        flow_name,
        # timeout=0,
        poll_interval=0,
        parameters=params,
        client=client
    )

    return flow_run


async def get_flow_run(id):
    client = get_client()
    flow_run = await client.read_flow_run(id)

    print(flow_run)
    return flow_run



if __name__ == "__main__":
    
    # flow_run = run_flow_from_deployment('first-flow/kevin_flow', {'name': 'Kevin'})
    # id = flow_run.id
    # print(f'FLOW ID - {id} {flow_run.__dict__.keys()}')
    
    # id = '07dd7c4d-315f-458c-b0b1-c3db89d862a8'
    # flow_run = get_flow_run(id)
    # print(flow_run.__dict__)
    first_flow.visualize()