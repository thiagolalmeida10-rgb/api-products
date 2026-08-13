const mysql = require("mysql2/promise");

const db = mysql.createPool({
  host: "mysql-produtos",
  user: "root",
  password: "root",
  database: "produtos",
  port: 3306,
});

module.exports = db;