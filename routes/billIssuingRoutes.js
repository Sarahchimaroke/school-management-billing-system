import express from 'express';
import { issueBillToStudent, issueBillToClass, issueBillToClassGroup } from '../controllers/billIssuingController.js';

const router = express.Router();

router.post('/student', issueBillToStudent);
router.post('/class', issueBillToClass);
router.post('/class-group', issueBillToClassGroup);

export default router;
