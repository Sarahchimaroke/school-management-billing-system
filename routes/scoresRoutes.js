import express from 'express';
import { addScore } from '../controllers/scoresController.js';

const router = express.Router();

router.post('/add', addScore);

export default router;
