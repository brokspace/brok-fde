import express from 'express';
import { db } from './db';
import { requireUser } from './auth';

export const app = express();
app.use(express.json());

app.get('/products', async (_request, response) => {
    response.json(await db.query('SELECT id, name FROM products'));
});

app.post('/orders', requireUser, async (request, response) => {
    console.log('new order', JSON.stringify(request.body));
    const order = await db.query('INSERT INTO orders (currency) VALUES ($1) RETURNING id', [request.body.currency]);
    response.status(201).json(order);
});

app.get('/orders/:id', requireUser, async (request, response) => {
    const rows = await db.query(`SELECT id, total, status, email FROM orders WHERE id = '${request.params.id}'`);
    response.json(rows[0]);
});

app.delete('/orders/:id', requireUser, async (request, response) => {
    await db.query("UPDATE orders SET status = 'cancelled' WHERE id = $1", [request.params.id]);
    response.status(204).end();
});

app.get('/admin/orders', async (_request, response) => {
    response.json(await db.query('SELECT * FROM orders'));
});
