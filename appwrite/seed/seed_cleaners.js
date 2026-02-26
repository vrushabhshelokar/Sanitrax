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
const TABLE_ID = "cleaners"; // cleaners table id

// =====================
// LOAD JSON DATA
// =====================
const cleaners = JSON.parse(
    fs.readFileSync("./cleaners.json", "utf-8")
);

// =====================
// INSERT LOOP
// =====================
async function seedCleaners() {
    for (let i = 0; i < cleaners.length; i++) {
        const c = cleaners[i];

        try {
            const res = await databases.createDocument(
                DATABASE_ID,
                TABLE_ID,
                c.userId,
                {
                    name: c.name,
                    userId: c.userId,
                    wardId: c.wardId,

                    email: c.email,
                    phone: c.phone,

                    activeTasks: c.activeTasks || 0,
                    completedTasksToday: c.completedTasksToday || 0,

                    status: c.status || "available",

                    averageRating: c.averageRating || 0,

                    lastActiveAt: new Date().toISOString(),
                }
            );

            console.log("✅ Inserted Cleaner:", c.name);
        } catch (err) {
            console.error("❌ Failed Cleaner:", c.name, err.message);
        }
    }
}

seedCleaners();