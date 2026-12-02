#!/usr/bin/env node
/** 앱 첫 화면용 snapshot.json을 실시간 데이터(Apps Script 웹앱)로 다시 만든다.
 *  사용: node tools/snapshot-refresh.mjs   (시즌 세팅·공지 수정 후 한 번 실행하고 commit/push) */
import fs from "node:fs";
import path from "node:path";
const REPO = path.resolve(path.dirname(new URL(import.meta.url).pathname), "..");
const api = fs.readFileSync(path.join(REPO, "anm-app/src/api.ts"), "utf8").match(/https:\/\/script\.google\.com\/macros\/s\/[\w-]+\/exec/)?.[0];
if (!api) throw new Error("api.ts에서 웹앱 주소를 못 찾음");
const j = await (await fetch(`${api}?action=content`)).json();
if (!j.ok) throw new Error(j.message || j.error);
fs.writeFileSync(path.join(REPO, "anm-app/src/snapshot.json"), JSON.stringify(j.data));
console.log("snapshot.json 갱신:", j.data.updatedAt, "· 프로젝트", j.data.projects.length, "· 일정", j.data.schedule.length);
