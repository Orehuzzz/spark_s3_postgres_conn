#!/bin/bash

SPARK_WORKLOAD=$1
echo "SPARK_WORKLOAD: $SPARK_WORKLOAD"

if [ "$SPARK_WORKLOAD" == "master" ]; then
  start-master.sh -p 7077

elif [[ $SPARK_WORKLOAD =~ "worker" ]]; then
  start-worker.sh spark://spark-master:7077

elif [ "$SPARK_WORKLOAD" == "history" ]; then
  start-history-server.sh

elif [ "$SPARK_WORKLOAD" == "jupyter" ]; then
  echo "Starting JupyterLab with PySpark..."
  export PYSPARK_DRIVER_PYTHON=jupyter
  export PYSPARK_DRIVER_PYTHON_OPTS="lab --ip=0.0.0.0 --port=8888 --allow-root --no-browser --ServerApp.token='' --ServerApp.password=''"
  jupyter lab --ip=0.0.0.0 --port=8888 --allow-root --no-browser --ServerApp.token='' --ServerApp.password=''

else
  echo "Unknown SPARK_WORKLOAD: $SPARK_WORKLOAD"
  exec "$@"
fi
