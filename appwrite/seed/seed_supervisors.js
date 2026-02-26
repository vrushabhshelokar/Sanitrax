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
const TABLE_ID = "supervisors"; // supervisors table id

// =====================
// LOAD JSON DATA
// =====================
const supervisors = JSON.parse(
    fs.readFileSync("./supervisors.json", "utf-8")
);

// =====================
// INSERT LOOP
// =====================
async function seedSupervisors() {
    for (let i = 0; i < supervisors.length; i++) {
        const s = supervisors[i];

        try {
            const res = await databases.createDocument(
                DATABASE_ID,
                TABLE_ID,
                s.userId,
                {
                    name: s.name,
                    userId: s.userId,
                    wardId: s.wardId,   // aligned with current ward format (e.g. "Ward 1")

                    email: s.email,
                    phone: s.phone,

                    toiletsManaged: s.toiletsManaged || 0,
                    wardAverageScore: s.wardAverageScore || 0,
                }
            );

            console.log("✅ Inserted Supervisor:", s.name);
        } catch (err) {
            console.error("❌ Failed Supervisor:", s.name, err.message);
        }
    }
}

seedSupervisors();