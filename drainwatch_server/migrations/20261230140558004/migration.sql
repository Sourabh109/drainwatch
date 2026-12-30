BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ai_analysis" (
    "id" bigserial PRIMARY KEY,
    "observationId" bigint NOT NULL,
    "drainPointId" bigint NOT NULL,
    "previousObservationId" bigint,
    "provider" text NOT NULL,
    "modelVersion" text NOT NULL,
    "isSimulated" boolean NOT NULL,
    "isFallbackAnalysis" boolean NOT NULL,
    "suitableForAnalysis" boolean NOT NULL,
    "debrisLevel" text NOT NULL,
    "visibleWater" text NOT NULL,
    "blockageIndicators" json NOT NULL,
    "imageQuality" text NOT NULL,
    "confidence" double precision NOT NULL,
    "uncertaintyNotes" text,
    "observations" json NOT NULL,
    "inspectionRecommended" boolean NOT NULL,
    "conditionTrend" text NOT NULL,
    "comparisonSummary" text,
    "severityScore" bigint,
    "scoringBreakdown" text,
    "rawResponseJson" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "ai_analysis_observation_idx" ON "ai_analysis" USING btree ("observationId");
CREATE INDEX "ai_analysis_drain_created_idx" ON "ai_analysis" USING btree ("drainPointId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "alert" (
    "id" bigserial PRIMARY KEY,
    "drainPointId" bigint NOT NULL,
    "observationId" bigint,
    "analysisId" bigint,
    "title" text NOT NULL,
    "summary" text NOT NULL,
    "severity" text NOT NULL,
    "status" text NOT NULL,
    "reasonCode" text NOT NULL,
    "isSimulated" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL,
    "resolvedAt" timestamp without time zone,
    "resolvedByUserId" text
);

-- Indexes
CREATE INDEX "alert_drain_status_idx" ON "alert" USING btree ("drainPointId", "status");
CREATE INDEX "alert_status_created_idx" ON "alert" USING btree ("status", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "drain_point" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "description" text,
    "roadName" text,
    "locality" text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "currentStatus" text NOT NULL,
    "latestConditionTrend" text NOT NULL,
    "observationCount" bigint NOT NULL,
    "lastObservedAt" timestamp without time zone,
    "isSimulated" boolean NOT NULL,
    "createdByUserId" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "drain_point_code_idx" ON "drain_point" USING btree ("code");
CREATE INDEX "drain_point_coords_idx" ON "drain_point" USING btree ("latitude", "longitude");
CREATE INDEX "drain_point_status_idx" ON "drain_point" USING btree ("currentStatus");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "observation" (
    "id" bigserial PRIMARY KEY,
    "drainPointId" bigint NOT NULL,
    "observerUserId" text,
    "observerName" text,
    "photoStoragePath" text NOT NULL,
    "photoContentType" text,
    "photoBytesSize" bigint,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "userNotes" text,
    "capturedAt" timestamp without time zone NOT NULL,
    "isSimulated" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "observation_drain_captured_idx" ON "observation" USING btree ("drainPointId", "capturedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "displayName" text NOT NULL,
    "email" text,
    "role" text NOT NULL,
    "neighborhood" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_auth_uid_idx" ON "user_profile" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "verification" (
    "id" bigserial PRIMARY KEY,
    "alertId" bigint NOT NULL,
    "drainPointId" bigint NOT NULL,
    "verifierUserId" text NOT NULL,
    "verifierName" text NOT NULL,
    "outcome" text NOT NULL,
    "notes" text,
    "verifiedAt" timestamp without time zone NOT NULL,
    "isSimulated" boolean NOT NULL
);

-- Indexes
CREATE INDEX "verification_alert_idx" ON "verification" USING btree ("alertId");
CREATE INDEX "verification_drain_idx" ON "verification" USING btree ("drainPointId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ai_analysis"
    ADD CONSTRAINT "ai_analysis_fk_0"
    FOREIGN KEY("observationId")
    REFERENCES "observation"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ai_analysis"
    ADD CONSTRAINT "ai_analysis_fk_1"
    FOREIGN KEY("drainPointId")
    REFERENCES "drain_point"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "alert"
    ADD CONSTRAINT "alert_fk_0"
    FOREIGN KEY("drainPointId")
    REFERENCES "drain_point"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "observation"
    ADD CONSTRAINT "observation_fk_0"
    FOREIGN KEY("drainPointId")
    REFERENCES "drain_point"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "verification"
    ADD CONSTRAINT "verification_fk_0"
    FOREIGN KEY("alertId")
    REFERENCES "alert"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "verification"
    ADD CONSTRAINT "verification_fk_1"
    FOREIGN KEY("drainPointId")
    REFERENCES "drain_point"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR drainwatch
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('drainwatch', '20261230140558004', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261230140558004', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
