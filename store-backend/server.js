const express = require('express');
const sql = require('mssql');
const cors = require('cors');

const app = express();
app.use(express.json());
app.use(cors());

const dbConfig = {
    user: 'sa',
    password: 'Password123',
    server: 'localhost\\SQLEXPRESS',
    database: 'OnlineStoreDB',
    options: {
        encrypt: false,
        trustServerCertificate: true
    }
};

sql.connect(dbConfig).then(pool => {
    if (pool.connected) {
        console.log('Connected to SSMS Database successfully!');
    }
}).catch(err => console.error('Database connection failed: ', err));

app.get('/api/orders', async (req, res) => {
    try {
        let pool = await sql.connect(dbConfig);
        let result = await pool.request().query('SELECT * FROM Orders');
        res.json(result.recordset);
    } catch (err) {
        res.status(500).send({ error: err.message });
    }
});

app.post('/api/orders', async (req, res) => {
    try {
        const { id, total, status, date } = req.body;
        let pool = await sql.connect(dbConfig);
        await pool.request()
            .input('id', sql.NVarChar, id)
            .input('total', sql.Decimal(18, 2), total)
            .input('status', sql.NVarChar, status)
            .input('date', sql.DateTime2, date)
            .query('INSERT INTO Orders (id, total, status, date) VALUES (@id, @total, @status, @date)');
        
        res.status(201).send({ message: 'Order saved successfully to SSMS!' });
    } catch (err) {
        res.status(500).send({ error: err.message });
    }
});

app.put('/api/orders/:id', async (req, res) => {
    try {
        const { id } = req.params;
        const { status } = req.body;
        let pool = await sql.connect(dbConfig);
        await pool.request()
            .input('id', sql.NVarChar, id)
            .input('status', sql.NVarChar, status)
            .query('UPDATE Orders SET status = @status WHERE id = @id');
        
        res.send({ message: 'Order status updated in SSMS!' });
    } catch (err) {
        res.status(500).send({ error: err.message });
    }
});

// FIXED: Added back the missing products endpoint route definition
app.get('/api/products', async (req, res) => {
    try {
        let pool = await sql.connect(dbConfig);
        let result = await pool.request().query('SELECT * FROM Products');
        res.json(result.recordset);
    } catch (err) {
        res.status(500).send({ error: err.message });
    }
});

app.post('/api/login', async (req, res) => {
    try {
        const { email, password } = req.body;
        let pool = await sql.connect(dbConfig);
        let result = await pool.request()
            .input('email', sql.NVarChar, email)
            .input('password', sql.NVarChar, password)
            .query('SELECT * FROM Users WHERE email = @email AND password = @password');
        
        if (result.recordset.length > 0) {
            res.status(200).json(result.recordset[0]); 
        } else {
            res.status(401).send({ error: 'Invalid email or password' });
        }
    } catch (err) {
        res.status(500).send({ error: err.message });
    }
});

app.post('/api/register', async (req, res) => {
    try {
        const { name, email, password, phone, address, city } = req.body;
        let pool = await sql.connect(dbConfig);
        await pool.request()
            .input('name', sql.NVarChar, name)
            .input('email', sql.NVarChar, email)
            .input('password', sql.NVarChar, password) 
            .input('phone', sql.NVarChar, phone)
            .input('address', sql.NVarChar, address)
            .input('city', sql.NVarChar, city)
            .query('INSERT INTO Users (name, email, password, phone, address, city) VALUES (@name, @email, @password, @phone, @address, @city)');
        
        res.status(201).send({ message: 'User registered successfully!' });
    } catch (err) {
        res.status(500).send({ error: err.message });
    }
});

const PORT = 3000;
// UPDATED: Bound to '0.0.0.0' so your physical phone on Wi-Fi can reach the server
app.listen(PORT, '0.0.0.0', () => {
    console.log(`Server running on http://0.0.0.0:${PORT}`);
});