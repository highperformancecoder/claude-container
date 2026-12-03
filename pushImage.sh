#docker login --username=highperformancecoder 
cp ~/.claude.json .
docker build --pull --network=host --tag highperformancecoder/claude-container .
docker push highperformancecoder/claude-container
