#base image
FROM node:18

#assign workdir
WORKDIR /usr/src/github-workflow

#copy files from local to node
COPY package*.json ./

# copy all to destination
COPY . .
RUN npm install

#expose to internet
EXPOSE 4000

#CMD
CMD ["npm", "start"]