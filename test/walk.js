// node test/walk.js story.json [walks] — random walks through every branch: each ending reachable, no dead ends, every choice taken
const fs=require('fs');const path=require('path');
const inkjs=require(path.join(__dirname,'..','lib','ink.js'));
const json=fs.readFileSync(process.argv[2],'utf8');const N=+process.argv[3]||20000;
const endings={};const choiceSeen=new Map();let dead=0,words=[],maxTurns=0;
let seed=12345;const rnd=()=>{seed=(seed*1103515245+12345)%2147483648;return seed/2147483648};
for(let w=0;w<N;w++){
  const s=new inkjs.Story(json);let ending=null,wc=0,turns=0;
  while(true){
    while(s.canContinue){const t=s.Continue();wc+=t.split(/\s+/).filter(Boolean).length;
      for(const tag of s.currentTags){if(tag.startsWith('ENDING:'))ending=tag.slice(7).trim()}}
    if(!s.currentChoices.length)break;
    s.currentChoices.forEach(c=>{if(!choiceSeen.has(c.text))choiceSeen.set(c.text,0)});
    const i=Math.floor(rnd()*s.currentChoices.length);const c=s.currentChoices[i];
    wc+=c.text.split(/\s+/).length;choiceSeen.set(c.text,choiceSeen.get(c.text)+1);
    s.ChooseChoiceIndex(i);turns++;
  }
  if(!ending){dead++;if(dead<3)console.log('DEAD END at',s.state.currentPathString)}
  else{endings[ending]=endings[ending]||{n:0,words:[]};endings[ending].n++;endings[ending].words.push(wc)}
  maxTurns=Math.max(maxTurns,turns);
}
console.log('walks',N,'dead ends',dead,'max choices per run',maxTurns);
for(const [k,v] of Object.entries(endings)){v.words.sort((a,b)=>a-b);
  console.log(k.padEnd(22),'runs',v.n,'words min/median/max',v.words[0],v.words[v.words.length>>1],v.words[v.words.length-1])}
const never=[...choiceSeen].filter(([t,n])=>!n);console.log('choices',choiceSeen.size,'never taken',never.length,never.map(x=>x[0]));
const EXPECT=['Thursday Regular','A Good First Steam','Steam Storm','Camera Shy','The Bench Outside'];
const miss=EXPECT.filter(e=>!endings[e]);
if(dead||miss.length||never.length){console.log('FAIL missing:',miss);process.exit(1)}console.log('PASS: all 5 endings reachable');
