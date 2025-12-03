import { v4 as uuidv4 } from 'uuid';
import getConnection from '../config/db.js';

export const addPayment = async (req, res) => {
  try {
    const { Amount, receiptNo, modeofPayment, Paidby, Date, termid, stu_id, class_id, academicyear_id, group_id } = req.body;
    const payment_id = uuidv4();
    const connection = await getConnection();
    const sql = `INSERT INTO Payment (payment_id, Amount, receiptNo, modeofPayment, Paidby, Date, termid, stu_id, class_id, academicyear_id, group_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`;
    await connection.execute(sql, [payment_id, Amount, receiptNo, modeofPayment, Paidby, Date, termid, stu_id, class_id, academicyear_id, group_id]);
    res.status(201).json({ message: 'Payment added successfully', payment_id });
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const getPaymentsByStudent = async (req, res) => {
  try {
    const { stu_id } = req.params;
    const connection = await getConnection();
    const sql = `SELECT * FROM Payment WHERE stu_id = ?`;
    const [rows] = await connection.execute(sql, [stu_id]);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};

export const getPaymentByReceipt = async (req, res) => {
  try {
    const { receiptNo } = req.params;
    const connection = await getConnection();
    const sql = `SELECT * FROM Payment WHERE receiptNo = ?`;
    const [rows] = await connection.execute(sql, [receiptNo]);
    if (rows.length === 0) {
      return res.status(404).json({ error: 'Payment not found' });
    }
    res.json(rows[0]);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Internal server error' });
  }
};
