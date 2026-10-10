#!/bin/bash

source ~/timebomb/Linux/python/venv/bin/activate

if pgrep -f "timebomb.py" > /dev/null; then
	pkill -f "timebomb.py"
else
	python ~/timebomb/Linux/python/timebomb.py
fi

