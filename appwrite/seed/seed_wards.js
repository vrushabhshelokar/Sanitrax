import { Client, Databases, ID } from "node-appwrite";
import fs from "fs";

// =====================
// ENV CONFIG
// =====================
const client = new Client()
    .setEndpoint(process.env.APPWRITE_ENDPOINT)
    .setProject(process.env.APPWRITE_PROJECT_ID)
    .setKey(process.env.APPWRITE_API_KEY);

const databases = new Databases(client);

const DATABASE_ID = process.env.DATABASE_ID;
const TABLE_ID = "wards"; // your wards table id

// =====================
// LOAD JSON DATA
// =====================
const wards = JSON.parse(
    fs.readFileSync("./wards.json", "utf-8")
);

// =====================
// INSERT LOOP
// =====================
async function seedWards() {
    for (let i = 0; i < wards.length; i++) {
        const w = wards[i];

        try {
            const res = await databases.createDocument(
                DATABASE_ID,
                TABLE_ID,
                w.id,
                {
                    name: w.name,
                    city: w.city,
                    zone: w.zone,
                    supervisorName: w.supervisorName,
                    contact: w.contact
                }
            );

            console.log("✅ Inserted Ward:", w.name);
        } catch (err) {
            console.error("❌ Failed Ward:", w.name, err.message);
        }
    }
}

seedWards();