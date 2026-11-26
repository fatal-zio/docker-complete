FROM node

WORKDIR /app

# Copy all solution files locally to the image at /app
COPY . /app

RUN npm install

# Expose port 80 to the outside world
EXPOSE 80

# Because this is CMD instead of RUN, this will run when a container is started from the image.
CMD ["node", "server.js"]
