#Base Image 
FROM node:22.21.0-alpine3.22

#Copying the source code to docker image
COPY index.js /home/app/index.js
# COPY package-lock.json /home/app/package-lock.js
COPY package.json /home/app/package.json
COPY logger /home/app/logger

COPY . /home/app/

WORKDIR /home/app/

RUN npm install 

EXPOSE 8000-8009

#this command runs automatically
CMD ["npm","start"]