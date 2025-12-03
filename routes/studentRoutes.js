import express from 'express';
import { addStudent, getAllStudents, getStudentById } from '../controllers/studentController.js';

const router = express.Router();

router.post('/add', addStudent);
router.get('/all', getAllStudents);
router.get('/:id', getStudentById);

export default router;
