#!/bin/bash

./fact.sh 20 &

for (( ; ; ))
do
    sleep 1
done