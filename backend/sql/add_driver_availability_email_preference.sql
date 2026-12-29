DROP PROCEDURE IF EXISTS ensure_driver_availability_email_preference;
DELIMITER //
CREATE PROCEDURE ensure_driver_availability_email_preference()
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'admin_users'
      AND COLUMN_NAME = 'receive_driver_availability_emails'
  ) THEN
    ALTER TABLE admin_users
      ADD COLUMN receive_driver_availability_emails TINYINT(1) NOT NULL DEFAULT 1
      AFTER phone_number;
  END IF;
END //
DELIMITER ;

CALL ensure_driver_availability_email_preference();
DROP PROCEDURE IF EXISTS ensure_driver_availability_email_preference;
