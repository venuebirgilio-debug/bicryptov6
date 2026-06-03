-- hotfix-011-disable-pow.sql
-- Disables Proof-of-Work captcha which is broken on Railway
-- (the /api/auth/pow/challenge endpoint returns 500 when Redis is unavailable
--  for storing challenge nonces — with PoW enabled this silently blocks ALL logins)
-- Safe to run multiple times (idempotent).

UPDATE `settings`
SET    `value` = 'false'
WHERE  `key`   = 'powCaptchaStatus';
