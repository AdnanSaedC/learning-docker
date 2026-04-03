# from is the dependencies which we want to install for our application
FROM node

ENV MONGO_DB_USERNAME=root \
    MONGO_DB_PWD=example

RUN mkdir -p testapp
# p means craete parent directory of needed

COPY . /testapp

# run npm install requirement.txt
# in our chase we are shipping the node modules itself

# commmand is the thing to execute once everything is set
CMD ["node","/testapp/server.js"]