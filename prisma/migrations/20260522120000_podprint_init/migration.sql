-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "Session" (
    "id" TEXT NOT NULL,
    "shop" TEXT NOT NULL,
    "state" TEXT NOT NULL,
    "isOnline" BOOLEAN NOT NULL DEFAULT false,
    "scope" TEXT,
    "expires" TIMESTAMP(3),
    "accessToken" TEXT NOT NULL,
    "userId" BIGINT,
    "firstName" TEXT,
    "lastName" TEXT,
    "email" TEXT,
    "accountOwner" BOOLEAN NOT NULL DEFAULT false,
    "locale" TEXT,
    "collaborator" BOOLEAN DEFAULT false,
    "emailVerified" BOOLEAN DEFAULT false,
    "refreshToken" TEXT,
    "refreshTokenExpires" TIMESTAMP(3),

    CONSTRAINT "Session_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Shop" (
    "id" TEXT NOT NULL,
    "shopDomain" TEXT NOT NULL,
    "installedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "uninstalledAt" TIMESTAMP(3),
    "plan" TEXT NOT NULL DEFAULT 'starter',
    "aiGenerationsUsed" INTEGER NOT NULL DEFAULT 0,
    "aiGenerationsLimit" INTEGER NOT NULL DEFAULT 50,
    "billingPeriodStart" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "fulfillmentEmail" TEXT,
    "brandColor" TEXT NOT NULL DEFAULT '#000000',
    "brandLogoUrl" TEXT,
    "contentModeration" TEXT NOT NULL DEFAULT 'strict',
    "defaultPrintMethod" TEXT NOT NULL DEFAULT 'dtf',

    CONSTRAINT "Shop_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProductConfig" (
    "id" TEXT NOT NULL,
    "shopId" TEXT NOT NULL,
    "productGid" TEXT NOT NULL,
    "printMethod" TEXT NOT NULL,
    "printAreas" JSONB NOT NULL,
    "allowedModes" JSONB NOT NULL,
    "textConfig" JSONB,
    "aiConfig" JSONB,
    "mockupUrl" TEXT NOT NULL,
    "enabled" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProductConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Design" (
    "id" TEXT NOT NULL,
    "shopId" TEXT NOT NULL,
    "productGid" TEXT NOT NULL,
    "printAreaKey" TEXT NOT NULL,
    "layersJson" JSONB NOT NULL,
    "previewUrl" TEXT NOT NULL,
    "rawAssetUrls" JSONB NOT NULL,
    "customerEmail" TEXT,
    "customerNote" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "moderationScore" DOUBLE PRECISION,
    "cartLineRefs" JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Design_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AIGeneration" (
    "id" TEXT NOT NULL,
    "shopId" TEXT NOT NULL,
    "prompt" TEXT NOT NULL,
    "enhancedPrompt" TEXT NOT NULL,
    "stylePreset" TEXT,
    "provider" TEXT NOT NULL,
    "model" TEXT NOT NULL,
    "resultUrls" JSONB NOT NULL,
    "costCents" INTEGER NOT NULL DEFAULT 0,
    "durationMs" INTEGER NOT NULL,
    "status" TEXT NOT NULL,
    "errorMessage" TEXT,
    "customerSession" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AIGeneration_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProductionFile" (
    "id" TEXT NOT NULL,
    "shopId" TEXT NOT NULL,
    "designId" TEXT NOT NULL,
    "shopifyOrderId" TEXT,
    "shopifyLineItemId" TEXT,
    "printMethod" TEXT NOT NULL,
    "fileUrl" TEXT NOT NULL,
    "fileFormat" TEXT NOT NULL,
    "dpi" INTEGER NOT NULL,
    "widthPx" INTEGER NOT NULL,
    "heightPx" INTEGER NOT NULL,
    "fileSizeBytes" INTEGER NOT NULL,
    "workOrderUrl" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "deliveredAt" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "ProductionFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FlaggedDesign" (
    "id" TEXT NOT NULL,
    "shopId" TEXT NOT NULL,
    "designId" TEXT NOT NULL,
    "reason" TEXT NOT NULL,
    "detectedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reviewedAt" TIMESTAMP(3),
    "reviewedBy" TEXT,
    "resolution" TEXT,
    "notes" TEXT,

    CONSTRAINT "FlaggedDesign_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlanUsageLog" (
    "id" TEXT NOT NULL,
    "shopId" TEXT NOT NULL,
    "metric" TEXT NOT NULL,
    "amount" INTEGER NOT NULL DEFAULT 1,
    "costCents" INTEGER NOT NULL DEFAULT 0,
    "meta" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "PlanUsageLog_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Shop_shopDomain_key" ON "Shop"("shopDomain");

-- CreateIndex
CREATE INDEX "ProductConfig_shopId_idx" ON "ProductConfig"("shopId");

-- CreateIndex
CREATE UNIQUE INDEX "ProductConfig_shopId_productGid_key" ON "ProductConfig"("shopId", "productGid");

-- CreateIndex
CREATE INDEX "Design_shopId_idx" ON "Design"("shopId");

-- CreateIndex
CREATE INDEX "Design_shopId_status_idx" ON "Design"("shopId", "status");

-- CreateIndex
CREATE INDEX "AIGeneration_shopId_createdAt_idx" ON "AIGeneration"("shopId", "createdAt");

-- CreateIndex
CREATE INDEX "ProductionFile_shopId_status_idx" ON "ProductionFile"("shopId", "status");

-- CreateIndex
CREATE INDEX "ProductionFile_shopifyOrderId_idx" ON "ProductionFile"("shopifyOrderId");

-- CreateIndex
CREATE INDEX "FlaggedDesign_shopId_resolution_idx" ON "FlaggedDesign"("shopId", "resolution");

-- CreateIndex
CREATE INDEX "PlanUsageLog_shopId_metric_createdAt_idx" ON "PlanUsageLog"("shopId", "metric", "createdAt");

-- AddForeignKey
ALTER TABLE "ProductConfig" ADD CONSTRAINT "ProductConfig_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "Shop"("shopDomain") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Design" ADD CONSTRAINT "Design_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "Shop"("shopDomain") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AIGeneration" ADD CONSTRAINT "AIGeneration_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "Shop"("shopDomain") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductionFile" ADD CONSTRAINT "ProductionFile_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "Shop"("shopDomain") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductionFile" ADD CONSTRAINT "ProductionFile_designId_fkey" FOREIGN KEY ("designId") REFERENCES "Design"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FlaggedDesign" ADD CONSTRAINT "FlaggedDesign_shopId_fkey" FOREIGN KEY ("shopId") REFERENCES "Shop"("shopDomain") ON DELETE RESTRICT ON UPDATE CASCADE;
