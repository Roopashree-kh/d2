npm init -y
npm install express
nano package.json
npm install
nano Dockerfile
sudo docker build --target builder -t builder-image .
sudo docker run -d -p 3000:3000 builder-image:latest
sudo docker build --target production -t production-image .
sudo docker run -d -p 3000:3000 --name cont2 production-image:latest
sudo docker images
sudo docker ps
curl http://localhost:3000
