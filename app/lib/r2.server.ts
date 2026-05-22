import {
  GetObjectCommand,
  PutObjectCommand,
  S3Client,
} from "@aws-sdk/client-s3";
import { getSignedUrl } from "@aws-sdk/s3-request-presigner";

const endpoint = process.env.R2_ENDPOINT;
const bucket = process.env.R2_BUCKET ?? "podprint-dev";

function getR2Client(): S3Client {
  return new S3Client({
    region: "auto",
    endpoint,
    credentials: {
      accessKeyId: process.env.R2_ACCESS_KEY_ID ?? "",
      secretAccessKey: process.env.R2_SECRET_ACCESS_KEY ?? "",
    },
    forcePathStyle: true,
  });
}

export async function getSignedUploadUrl(key: string, expiresIn = 900) {
  const client = getR2Client();
  const command = new PutObjectCommand({ Bucket: bucket, Key: key });
  return getSignedUrl(client, command, { expiresIn });
}

export async function getSignedDownloadUrl(key: string, expiresIn = 3600) {
  const client = getR2Client();
  const command = new GetObjectCommand({ Bucket: bucket, Key: key });
  return getSignedUrl(client, command, { expiresIn });
}

export function buildObjectKey(
  shopDomain: string,
  designId: string,
  filename: string,
) {
  return `${shopDomain}/designs/${designId}/${filename}`;
}
