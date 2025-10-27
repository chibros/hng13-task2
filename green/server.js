const express = require('express');
const app = express();
const PORT = process.env.PORT || 3002;

app.get('/', (req, res) => {
  res.send('Hello from GREEN version!');
});

app.listen(PORT, () => {
  console.log(`GREEN app running on port ${PORT}`);
});