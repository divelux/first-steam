#!/bin/bash
# build.sh — compile src/first-steam.ink with the Ink compiler (inkjs/full) and pack everything into one index.html
# needs: node + npm package inkjs (NODE_PATH or ./node_modules); run test/walk.js afterwards
set -e
cd "$(dirname "$0")"
node -e '
const fs=require("fs");const {Compiler}=require("inkjs/full");
const c=new Compiler(fs.readFileSync("src/first-steam.ink","utf8"));const s=c.Compile();
if((c.errors||[]).length){console.error(c.errors);process.exit(1)}
fs.writeFileSync("first-steam.json",s.ToJson());
let h=fs.readFileSync("src/template.html","utf8");const ink=fs.readFileSync("lib/ink.js","utf8");const js=fs.readFileSync("first-steam.json","utf8");
if(/<\/script/i.test(ink+js))throw "script tag in payload";
h=h.replace("/*INKJS*/",()=>ink).replace("/*STORY*/",()=>js);fs.writeFileSync("index.html",h);console.log("index.html",h.length)'
node test/walk.js first-steam.json 20000
