const express = require('express');
const app = express();
const PORT = process.env.PORT || 3001;

app.get('/', (req, res) => {
  res.send('Hello from BLUE version!');
});

app.listen(PORT, () => {
  console.log(`BLUE app running on port ${PORT}`);
});