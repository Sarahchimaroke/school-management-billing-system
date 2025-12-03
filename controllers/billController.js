import { v4 as uuidv4 } from 'uuid';
import getConnection from '../config/db.js';

export const createBill = async (req, res) => {
  try {
    const { bill_title } = req.body;
    const bill_id = uuidv4();
    const connection = await getConnection();
    const sql = `INSERT INTO Bill (bill_id, bill_title) VALUES (?, ?)`;
    await connection.execute(sql, [bill_id, bill_title]);
    res.status(201).json({ message: 'Bill created successfully', bill_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const addBillDetails = async (req, res) => {
  try {
    const { bill_id, description, Amount } = req.body;
    const bill_detail_id = uuidv4();
    const connection = await getConnection();
    const sql = `INSERT INTO Bill_detail (bill_detail_id, bill_id, description, Amount) VALUES (?, ?, ?, ?)`;
    await connection.execute(sql, [bill_detail_id, bill_id, description, Amount]);
    res.status(201).json({ message: 'Bill details added successfully', bill_detail_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const getBillDetails = async (req, res) => {
  try {
    const { bill_id } = req.params;
    const connection = await getConnection();
    const sql = `SELECT * FROM Bill_detail WHERE bill_id = ?`;
    const [rows] = await connection.execute(sql, [bill_id]);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
