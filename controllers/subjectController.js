import { v4 as uuidv4 } from 'uuid';
import getConnection from '../config/db.js';

export const addSubject = async (req, res) => {
  try {
    const { subject_name } = req.body; // Assuming subject table has subject_id (UUID), subject_name
    const subject_id = uuidv4();
    const connection = await getConnection();
    const sql = `INSERT INTO subject (subject_id, subject_name) VALUES (?, ?)`;
    await connection.execute(sql, [subject_id, subject_name]);
    res.status(201).json({ message: 'Subject added successfully', subject_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const assignTeacherToSubject = async (req, res) => {
  try {
    const { subject_id, teacher_id } = req.body;
    const assign_id = uuidv4(); // Assuming subject_teachers has assign_id (UUID), subject_id, teacher_id
    const connection = await getConnection();
    const sql = `INSERT INTO subject_teachers (assign_id, subject_id, teacher_id) VALUES (?, ?, ?)`;
    await connection.execute(sql, [assign_id, subject_id, teacher_id]);
    res.status(201).json({ message: 'Teacher assigned to subject successfully', assign_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
