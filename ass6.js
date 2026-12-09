// Assignment 6: MongoDB CRUD operations and aggregation (mongosh).
// Run: mongosh "mongodb://localhost:27017" assignment.js
// For interactive shell, use CollegeDB; in a script, use getSiblingDB.
db = db.getSiblingDB('CollegeDB');
// CREATE: insert documents into a collection.
db.students.insertMany([
    {_id: 1, name: 'Yash', department: 'CS', marks: 85},
    {_id: 2, name: 'Om', department: 'CS', marks: 75},
    {_id: 3, name: 'Rahul', department: 'IT', marks: 90},
    {_id: 4, name: 'Amit', department: 'IT', marks: 65},
    {_id: 5, name: 'Rohan', department: 'CS', marks: 60}
]);
// READ: display all students and students with marks above 75.
printjson(db.students.find().toArray());
printjson(db.students.find({marks: {$gt: 75}}).toArray());
// Projection: only name and marks, hide _id.
printjson(db.students.find({}, {_id: 0, name: 1, marks: 1}).toArray());
// UPDATE: change one student's marks.
printjson(db.students.updateOne({_id: 2}, {$set: {marks: 80}}));
// UPDATE: increase marks of all CS students by 5.
printjson(db.students.updateMany({department: 'CS'}, {$inc: {marks: 5}}));
// DELETE: remove student 5.
printjson(db.students.deleteOne({_id: 5}));
// AGGREGATION: count and average marks by department.
printjson(db.students.aggregate([
    {$group: {_id: '$department', total: {$sum: 1}, avgMarks: {$avg: '$marks'}}},
    {$sort: {_id: 1}}
]).toArray());
// Expected: CS total 2, avgMarks 87.5; IT total 2, avgMarks 77.5.
// Extra: match/filter then group and sort.
printjson(db.students.aggregate([
    {$match: {marks: {$gte: 75}}},
    {$group: {_id: '$department', highest: {$max: '$marks'}}},
    {$sort: {highest: -1}}
]).toArray());
// Run on fresh collection. Reset sample only if desired: db.students.drop();
