# Mehrotra Diagnostics
Next.js + MySQL. Admin panel: /admin

## Run
1. Create a MySQL database. Copy .env.example to .env and fill it in.
2. npm install && npm run setup && npm run build && npm start

## GoDaddy (Node.js hosting; menu names depend on the plan)
1. Create a MySQL database and user.
2. Upload the ZIP (no node_modules). Set Node 20+, and set the .env values as environment variables.
3. Run npm install, npm run setup (needs a .env file; delete ADMIN_PASSWORD afterwards), npm run build.
4. Start command: npm start (uses the host's PORT).
5. Point the domain to the app and enable SSL; admin login needs HTTPS.

## Backup / restore
mysqldump -u USER -p DB > backup.sql
mysql -u USER -p DB < backup.sql

## Troubleshooting
500 error: check DATABASE_URL and SESSION_SECRET (32+ characters), and the app logs.
