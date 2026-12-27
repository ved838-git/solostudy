BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "study_chunk_caches" (
    "id" bigserial PRIMARY KEY,
    "sessionKey" text NOT NULL,
    "chunkIndex" bigint NOT NULL,
    "language" text NOT NULL,
    "payloadJson" text NOT NULL,
    "audioFilename" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "study_chunk_cache_lookup_idx" ON "study_chunk_caches" USING btree ("sessionKey", "chunkIndex", "language");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "study_chunks" (
    "id" bigserial PRIMARY KEY,
    "sessionKey" text NOT NULL,
    "chunkIndex" bigint NOT NULL,
    "rawText" text NOT NULL,
    "wordCount" bigint NOT NULL,
    "density" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "study_chunk_session_idx" ON "study_chunks" USING btree ("sessionKey", "chunkIndex");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "study_sessions" (
    "id" bigserial PRIMARY KEY,
    "sessionKey" text NOT NULL,
    "fileName" text NOT NULL,
    "totalChunks" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "study_session_key_idx" ON "study_sessions" USING btree ("sessionKey");


--
-- MIGRATION VERSION FOR solostudy
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('solostudy', '20261227112752578', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261227112752578', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
