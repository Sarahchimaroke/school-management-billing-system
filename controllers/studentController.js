import { v4 as uuidv4 } from 'uuid';
import getConnection from '../config/db.js';

export const addStudent = async (req, res) => {
  try {
    const { regnumber, fullname, dob, gender, group_id, classid } = req.body;
    const st_id = uuidv4();
    const connection = await getConnection();
    const sql = `INSERT INTO student (st_id, regnumber, fullname, dob, gender, group_id, classid, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())`;
    await connection.execute(sql, [st_id, regnumber, fullname, dob, gender, group_id, classid]);
    res.status(201).json({ message: 'Student added successfully', st_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const getAllStudents = async (req, res) => {
  try {
    const connection = await getConnection();
    const sql = `SELECT * FROM student`;
    const [rows] = await connection.execute(sql);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const getStudentById = async (req, res) => {
  try {
    const { id } = req.params;
    const connection = await getConnection();
    const sql = `SELECT * FROM student WHERE st_id = ?`;
    const [rows] = await connection.execute(sql, [id]);
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Student not found' });
    }
    res.json(rows[0]);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
