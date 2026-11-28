import express from 'express';
import 'dotenv/config';
import router from './routers/users_routers.js';
import cookieParser from 'cookie-parser';
import cors from 'cors';

const app = express();

app.set('trust proxy', 1);

const allowedOrigins = [
  'http://localhost:5173',
  process.env.FRONTEND_URL, 
].filter(Boolean);

app.use(
  cors({
    origin: allowedOrigins,
    credentials: true,
  })
);

app.use(express.json());
app.use(cookieParser());
app.use('/api', router);

app.post('/api/test', (req, res) => {
  res.status(200).json({
    success: true,
    message: 'POST request successful',
    data: req.body,
  });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, '0.0.0.0', () => {
  console.log(`Server running on port ${PORT}`);
});