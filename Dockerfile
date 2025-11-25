#base image 
#lightweight version of node image
FROM node:20-alpine   

#setting working directory inside the container
WORKDIR /app

#copy the package.json file
COPY package.json .

#install dependencies
RUN npm install

#copying files from local machine to container
COPY . .  

#running the command to start the application
CMD ["npm", "start"]