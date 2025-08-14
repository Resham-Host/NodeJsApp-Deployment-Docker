const express = require('express');  // Import Express framework
const app = express();  // Create an Express app instance
const port = 3000;  // Define the port to listen on

// Define a route for the root URL
app.get('/', (req, res) => {
  res.send('Hello, World! This is a Node.js web app automated via CI/CD with GitHub Actions and Docker.');
});

// Start the server and log a message
app.listen(port, () => {
  console.log(`Server is running on http://localhost:${port}`);
});