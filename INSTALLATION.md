# Installation on Windows
1. Start one XAMPP Apache and MariaDB instance. Tested with Apache 2.4.72 / PHP 8.2.37, PHP CLI 8.5.12 and MariaDB 10.11.20. Enable pdo_mysql, mbstring, mod_rewrite and AllowOverride All. Use localhost only.
2. Extract CampusBook under the running Apache DocumentRoot. Include .htaccess. On the development PC the active root was C:\xampp\htdocs\your-project\htdocs. Its CampusBook junction already points to C:\xampp\htdocs\CampusBook. Do not copy over that junction.
3. In phpMyAdmin check that **campusbook does not exist**. Import sql/schema.sql at server level then sql/seed.sql once. Stop on any error. Alternatively start the MariaDB client from the project folder using C:\xampp\mysql\bin\mysql.exe -u root -p and issue these commands separately.

       SOURCE sql/schema.sql;
       SOURCE sql/seed.sql;
       USE campusbook;
       SOURCE sql/test_data.sql;

4. Copy config/database.example.php to config/database.php in a new install. Enter the local DB user and password. Use SELECT, INSERT, UPDATE and DELETE on campusbook only for the application. Keep this file untracked. No package manager or remote CDN is needed for the site.
5. Visit http://localhost/CampusBook/ and sign in with README credentials. Confirm that /CampusBook/sql/schema.sql and /CampusBook/config/database.php return 403. If they do not, stop serving the project and correct Apache overrides. A 404 at the root usually indicates the wrong DocumentRoot.

## Separate manual reset
Export campusbook including structure and data. Verify the backup in another instance. Prefer a new database name by changing both scripts and the local DSN together. To reuse the exact name only the database owner may explicitly remove the selected campusbook in phpMyAdmin after authorization and backup verification. Then repeat step 3. No project script drops a database. Do not reset campus_booking or any unrelated schema.

## QA only
See docs/testing/test-plan.md. Never serve the project root with a public PHP development server because it ignores .htaccess.
