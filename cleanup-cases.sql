-- Clean Cases with null assignedUserId
-- This will delete all cases that don't have an assigned user

DELETE FROM time_entries WHERE case_id IN (SELECT id FROM cases WHERE assigned_user_id IS NULL);
DELETE FROM events WHERE case_id IN (SELECT id FROM cases WHERE assigned_user_id IS NULL);
DELETE FROM documents WHERE case_id IN (SELECT id FROM cases WHERE assigned_user_id IS NULL);
DELETE FROM cases WHERE assigned_user_id IS NULL;

-- Verify deletion
SELECT COUNT(*) as cases_without_user FROM cases WHERE assigned_user_id IS NULL;
SELECT COUNT(*) as total_cases FROM cases;
