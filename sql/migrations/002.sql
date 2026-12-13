BEGIN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS role text NOT NULL DEFAULT 'owner' CHECK(role IN ('owner','manager','receptionist','trainer'));
ALTER TABLE users ADD COLUMN IF NOT EXISTS active boolean NOT NULL DEFAULT true;
ALTER TABLE members ADD COLUMN IF NOT EXISTS deleted_at timestamptz;
CREATE TABLE IF NOT EXISTS trainers(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,gym_id bigint NOT NULL REFERENCES gyms(id),name text NOT NULL,phone text NOT NULL,specialization text NOT NULL,active boolean NOT NULL DEFAULT true,UNIQUE(gym_id,id));
ALTER TABLE members ADD COLUMN IF NOT EXISTS trainer_id bigint;
DO $$ BEGIN IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname='members_trainer_fk' AND conrelid='members'::regclass) THEN ALTER TABLE members ADD CONSTRAINT members_trainer_fk FOREIGN KEY(gym_id,trainer_id) REFERENCES trainers(gym_id,id); END IF; END $$;
COMMIT;
