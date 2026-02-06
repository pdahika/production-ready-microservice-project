#!/bin/bash

CLUSTER_NAME="prod-eks-cluster" #change this
REGION="ap-south-1"             #change this

aws eks update-kubeconfig --name $CLUSTER_NAME --region $REGION
