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
const TABLE_ID = "cleaningtasks"; // your table id

// =====================
// LOAD JSON DATA
// =====================
const tasks = JSON.parse(
    fs.readFileSync("./cleaningtasks.json", "utf-8")
);

// =====================
// INSERT LOOP
// =====================
async function seedTasks() {
    for (const t of tasks) {
        try {
            const res = await databases.createDocument(
                DATABASE_ID,
                TABLE_ID,
                t.id || ID.unique(),
                {
                    toiletId: t.toiletId,
                    assignedTo: t.assignedTo,

                    taskTitle: t.taskTitle,
                    taskDescription: t.taskDescription,

                    category: t.category,

                    priority: t.priority,        // severe | high | medium | low
                    status: t.status,            // pending | in-progress | completed

                    source: t.source,            // AI | manual

                    startedAt: null,
                    dueAt: new Date(Date.now() + 2 * 60 * 60 * 1000).toISOString(),
                    completedAt: null,

                    visionLogId: null
                }
            );

            console.log("✅ Inserted Task:", t.taskTitle);
        } catch (err) {
            console.error("❌ Failed Task:", t.taskTitle, err.message);
        }
    }
}

seedTasks();