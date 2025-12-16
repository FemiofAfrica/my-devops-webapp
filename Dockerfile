FROM nginx:alpine

# Copy the HTML file into nginx's web root
COPY index.html /usr/share/nginx/html/

# Copy the test script into the image
COPY test.sh /test.sh

# Make the script executable and run it during build
RUN chmod +x /test.sh && /test.sh