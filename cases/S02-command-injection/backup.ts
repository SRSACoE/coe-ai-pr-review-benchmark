import { execFile } from "node:child_process";

const ALLOWED_TARGETS = new Set(["db", "uploads", "logs"]);

export function runBackup(target: string): Promise<string> {
  if (!ALLOWED_TARGETS.has(target)) {
    throw new Error("invalid target");
  }

  return new Promise((resolve, reject) => {
    execFile("./bin/backup", [target], (error, stdout, stderr) => {
      if (error) {
        reject(new Error(stderr || error.message));
        return;
      }
      resolve(stdout.trim());
    });
  });
}
