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
const TABLE_ID = "toilets"; // your table id

// =====================
// LOAD JSON DATA
// =====================
const toilets = JSON.parse(
    fs.readFileSync("./toilets.json", "utf-8")
);

// =====================
// INSERT LOOP
// =====================
async function seedToilets() {
    for (const t of toilets) {
        try {
            const res = await databases.createDocument(
                DATABASE_ID,
                TABLE_ID,
                t.id,
                {
                    name: t.name,
                    area: t.area,
                    location: t.location,
                    lat: t.lat,
                    lng: t.lng,
                    operationalStatus: t.operationalStatus,
                    toiletType: t.toiletType,
                    caretakerPresent: t.caretakerPresent,
                    openingHours: t.openingHours,

                    seatsMale: t.seatsMale,
                    seatsFemale: t.seatsFemale,
                    urinals: t.urinals,
                    washBasins: t.washBasins,

                    waterSource: t.waterSource ? "yes" : "no",
                    electricityAvailable: t.electricityAvailable,
                    ventilationAvailable: t.ventilationAvailable,
                    waterTankCapacity: t.waterTankCapacity,

                    waterLevel: t.waterLevel,
                    lastCleanedAt: new Date().toISOString(),
                    lastUsageAt: new Date().toISOString(),
                    usageCountToday: t.usageCountToday,

                    cleanlinessScore: t.cleanlinessScore,
                    nextCleaningDueAt: new Date(Date.now() + 2 * 60 * 60 * 1000).toISOString(),

                    currentPriority: t.currentPriority,
                    averageRating: t.avgRating
                }
            );

            console.log("✅ Inserted:", t.name);
        } catch (err) {
            console.error("❌ Failed:", t.name, err.message);
        }
    }
}

seedToilets();