FROM python:3.14-slim

WORKDIR /app

RUN pip install --no-cache-dir patchright==1.64.3

# Install Chrome and its system dependencies.
RUN patchright install --with-deps chrome

CMD ["python", "/app/src/scheduler.py"]
