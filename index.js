import express from 'express';
import mysql from 'mysql2/promise';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

app.use(express.static('public'));

const app = express();
const port = 3000;

// Configurar la conexión a la base de datos
const connection = mysql.createConnection({
  host: 'contenedor-maestro',
  user: 'root',
  password: 'password',
  database: 'productosdb'
});

// CRUD para productos
app.use(express.json());

// Crear producto
app.post('/productos', async (req, res) => {
    const { nombre, precio } = req.body;
    try {
        const [result] = await connection.execute('INSERT INTO productos (nombre, precio) VALUES (?, ?)', [nombre, precio]);
        res.json({ id: result.insertId, nombre, precio });
    } catch (error) {
        console.error('Error al crear producto:', error);
        res.status(500).json({ error: 'Error al crear producto' });
    }
});

// Actualizar producto
app.put('/productos/:id', async (req, res) => {
    const { id } = req.params;
    const { nombre, precio } = req.body;
    try {
        await connection.execute('UPDATE productos SET nombre = ?, precio = ? WHERE id = ?', [nombre, precio, id]);
        res.json({ id, nombre, precio });
    } catch (error) {
        console.error('Error al actualizar producto:', error);
        res.status(500).json({ error: 'Error al actualizar producto' });
    }   
});

app.delete('/productos/:id', async (req, res) => {
    const { id } = req.params;

    try {
        await connection.execute(
            'DELETE FROM productos WHERE id = ?',
            [id]
        );

        res.json({
            mensaje: 'Producto eliminado'
        });

    } catch (error) {
        console.error(error);
        res.status(500).json({
            error: 'Error al eliminar producto'
        });
    }
});

// Ruta para obtener todos los productos
app.get('/productos', async (req, res) => {
  try {
    const [rows] = await connection.execute('SELECT * FROM productos');
    res.json(rows);
  } catch (error) {
    console.error('Error al obtener productos:', error);
    res.status(500).json({ error: 'Error al obtener productos' });
  }
});

app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(port, () => {
  console.log(`Servidor corriendo en http://localhost:${port}`);
});
