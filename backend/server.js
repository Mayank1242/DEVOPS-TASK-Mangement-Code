import express from "express";
import api from './routes/index.js'
import dotenv from 'dotenv'
import mongoose from "mongoose";
import cors from "cors";

dotenv.config()
mongoose.connect(process.env.MONGODB_PATH)
    .then(() => console.log('MongoDB connected'))
    .catch((e) => console.error('MongoDB connection error:', e))


const PORT = process.env.SERVER_PORT || 9000
const origin = process.env.CORS_ORIGIN || 'http://localhost:3000'

const app = express()

app.use(cors({
    origin
}));
app.use(express.json())
app.use(express.urlencoded({ extended: true }))

app.use(api)

// basic error logging middleware
app.use((err, req, res, next) => {
    console.error('Unhandled error:', err)
    res.status(500).send({ error: true, message: 'Internal Server Error' })
})

app.listen(PORT, () => {
    console.log(`Your app is running in http://localhost:${PORT}`)
    if (!process.env.MONGODB_PATH) console.warn('Warning: MONGODB_PATH is not set in environment')
})