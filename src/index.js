const express = require('express');
const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
  res.send("This is multi-staged Docker example");
});

app.listen(PORT, () => {
  console.log(`App is running in Port number: ${PORT}`);
});
