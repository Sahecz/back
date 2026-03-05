-- Clean Database Script
-- This will delete all existing clients and related data

-- Delete in correct order to respect foreign keys
DELETE FROM invoice_items WHERE invoice_id IN (SELECT id FROM invoices);
DELETE FROM payments WHERE invoice_id IN (SELECT id FROM invoices);
DELETE FROM invoices WHERE client_id IN (SELECT id FROM clients);
DELETE FROM documents WHERE client_id IN (SELECT id FROM clients);
DELETE FROM time_entries WHERE case_id IN (SELECT id FROM cases WHERE client_id IN (SELECT id FROM clients));
DELETE FROM events WHERE case_id IN (SELECT id FROM cases WHERE client_id IN (SELECT id FROM clients));
DELETE FROM cases WHERE client_id IN (SELECT id FROM clients);
DELETE FROM clients;

-- Verify deletion
SELECT COUNT(*) as remaining_clients FROM clients;
