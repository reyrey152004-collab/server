const express = require('express');
const fs = require('fs');
const path = require('path');
const morgan = require('morgan');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3000;
const HOST = process.env.HOST || '0.0.0.0';
const dataDir = path.join(__dirname, 'data');
const dataFile = path.join(dataDir, 'saved-data.json');

app.use(cors());
app.use(express.json());
app.use(morgan('dev'));

if (!fs.existsSync(dataDir)) {
  fs.mkdirSync(dataDir, { recursive: true });
}

const loadSavedData = () => {
  if (!fs.existsSync(dataFile)) {
    return [];
  }

  try {
    const raw = fs.readFileSync(dataFile, 'utf8');
    return JSON.parse(raw);
  } catch (error) {
    console.error('Failed to read saved-data.json:', error);
    return [];
  }
};

const saveDataList = (list) => {
  fs.writeFileSync(dataFile, JSON.stringify(list, null, 2), 'utf8');
};

app.post('/api/save', (req, res) => {
  const payload = req.body;

  if (!payload || typeof payload !== 'object') {
    return res.status(400).json({ error: 'Request body must be valid JSON.' });
  }

  const savedList = loadSavedData();
  const entry = {
    id: Date.now().toString(),
    receivedAt: new Date().toISOString(),
    data: payload
  };

  savedList.push(entry);
  saveDataList(savedList);

  res.json({ success: true, entry });
});

app.get('/api/data', (req, res) => {
  const savedList = loadSavedData();
  res.json({ count: savedList.length, items: savedList });
});

app.get('/', (req, res) => {
  res.send('EXE data server is running. Use POST /api/save to store data.');
});

app.listen(PORT, HOST, () => {
  console.log(`Server listening on http://${HOST === '0.0.0.0' ? '0.0.0.0' : HOST}:${PORT}`);
});
