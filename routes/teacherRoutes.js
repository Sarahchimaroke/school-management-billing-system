import express from 'express';
import { addTeacher } from '../controllers/teacherController.js';

const router = express.Router();

router.post('/add', addTeacher);

export default router;
