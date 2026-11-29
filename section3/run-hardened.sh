#!/bin/bash
docker run --rm -d --name final -p 5000:5000 --read-only --cap-drop ALL --security-opt no-new-privileges:true --security-opt seccomp=seccomp.json --pids-limit 100 --memory 256m --cpus 0.5 ia462-final:local
