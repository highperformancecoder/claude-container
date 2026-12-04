#docker login --username=highperformancecoder 
cp ~/.claude.json .
gitUserName=`git config get user.name`
gitEmail=`git config get user.email`
docker build --pull --network=host --build-arg gitUserName="$gitUserName" --build-arg gitEmail=$gitEmail --tag highperformancecoder/claude-container .
docker push highperformancecoder/claude-container
