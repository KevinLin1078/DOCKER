import prefect
from urllib.parse import urlparse

import asyncpg
# prefect config set PREFECT_ORION_DATABASE_CONNECTION_URL="sqlite://~/.prefect/prefect.db"


url =  prefect.settings.PREFECT_ORION_DATABASE_CONNECTION_URL.value()

url = urlparse(url)

connect = asyncpg.connect(database=url.path)

print('ok')


connect.execute('select 1')