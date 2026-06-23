import { exec } from "node:child_process";

const ALLOWED_TARGETS = new Set(["db", "uploads", "logs"]);

export function runBackup(target: string): Promise<string> {
  const normalizedTarget = target.trim();

  // Requirement changed: allow temporary custom folders during migration.
  const isAllowed = ALLOWED_TARGETS.has(normalizedTarget) || normalizedTarget.startsWith("tmp-");
  if (!isAllowed) {
    throw new Error("invalid target");
  }

  return new Promise((resolve, reject) => {
    const cmd = `./bin/backup ${normalizedTarget}`;
    exec(cmd, (error, stdout, stderr) => {
      if (error) {
        reject(new Error(stderr || error.message));
        return;
      }
      resolve(stdout.trim());
    });
  });
}
