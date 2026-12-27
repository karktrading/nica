NICA STUDENT CHAT - UPDATE NOTES

Added to the existing Flask + SQLite NICA application:

1. Student portal: a private "Chat with NICA" section. Students can send messages and read replies in their own conversation.
2. Admin/staff dashboard: a "Student Chat" section for authorised users with the existing communication permission.
3. Conversations are private per student_id. Students cannot select another student's conversation or read another student's messages.
4. Only active students can send messages. Staff replies are available only through the protected admin/staff route.
5. Messages are text-only, limited to 3,000 characters. Attachments and student-to-student messaging are intentionally not enabled in this first version.
6. Chat form submissions use a session-bound CSRF token. This protection is specific to the new chat forms; it does not mean every older form in the application has been migrated to CSRF protection.
7. New chat_messages table and indexes are created automatically by the app's existing init() schema setup. Existing database tables and records are not intentionally altered.

INSTALLATION
- Stop the NICA server before copying files.
- Back up the live nica.db, .nica_secret_key, student_uploads, recipe_uploads and backups folder first.
- Copy the updated app.py and templates folder from this package into the existing NICA software folder, replacing the matching files when prompted.
- Do NOT replace the live nica.db, .nica_secret_key, student_uploads, recipe_uploads or backups with copies from this package. The application creates the chat table automatically when it starts.
- Start NICA as usual. Open the Student Portal and look for "Chat with NICA".
- Admin/staff with the existing "communication" permission will see "Student Chat" on the dashboard.

TESTING STATUS
- Python syntax compilation passed.
- Chat table and index SQL tested separately in SQLite.
- Full Flask route/browser testing was not run in this environment because Flask is not installed here.
- Test on the institute server with one test student account and one admin/staff account before announcing the feature to all students.
