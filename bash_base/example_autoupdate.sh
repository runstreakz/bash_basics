#!/bin/bash

echo "Start system update: $(date)"
apt updat e && apt upgrad e -y

echo "Update successful ended: $(date)"
