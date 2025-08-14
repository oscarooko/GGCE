Begin Tran

UPDATE a
SET is_web_visible = 'N'
FROM accession_inv_attach a

rollback
--commit