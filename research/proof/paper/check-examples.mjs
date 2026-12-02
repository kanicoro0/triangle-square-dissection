// Independent integer census for the two worked examples in the paper.
// Run from repository root: node research/proof/paper/check-examples.mjs
// This is not a Lean replay and does not certify the full enumeration.
import { readFileSync } from "node:fs";

function audit(smallText,heavyText,guideText){
  function eq(a,b,label){if(JSON.stringify(a)!==JSON.stringify(b))throw Error(label+": "+JSON.stringify(a)+" != "+JSON.stringify(b));}
  const sum=a=>a.reduce((s,x)=>s+x,0);
  const bit=(m,i)=>(m>>>i)&1;
  const pop=n=>{let k=0;while(n){n&=n-1;k++;}return k;};
  const parse=s=>({
    sites:[...s.matchAll(/⟨(false|true),(\d+),(-?\d+)⟩/g)].map(m=>({square:m[1]==="true",degree:+m[2],charge:+m[3]})),
    leaves:[...s.matchAll(/⟨(\d+),(\d+),(\d+),(\d+),(false|true)⟩/g)].map(m=>({a:+m[1],b:+m[2],g:+m[3],row:+m[4],sign:m[5]==="true"?-1:1}))
  });
  function catalog(m){
    if(m.sites.length>20||m.leaves.length>30)throw Error("illustrative audit only");
    let result=[];
    for(let mask=1;mask<(1<<m.sites.length);mask++){
      let d=0,c=0,inside=0,cut=0;
      m.sites.forEach((s,i)=>{if(bit(mask,i)){d+=s.degree-2;c+=s.charge;}});
      if(c!==0||d< -2||d%2!==0)continue;
      m.leaves.forEach((e,i)=>{let a=bit(mask,e.a),b=bit(mask,e.b);inside+=a&b;if(a!==b)cut|=1<<i;});
      if(inside%2===0)result.push([mask,2+d/2,cut]);
    }
    return result;
  }
  const joins=(a,b)=>(a[0]&b[0])===0&&pop(a[2]&b[2])%2===0;
  function covers(m,blocks){
    let out=[];
    function visit(rem,prior){
      if(rem===0){if(prior.some(b=>b[1]>1))out.push(prior);return;}
      const first=rem&-rem;
      for(const b of blocks)if((b[0]&first)!==0&&(rem&b[0])===b[0]&&prior.every(a=>joins(a,b)))visit(rem^b[0],[...prior,b]);
    }
    visit((1<<m.sites.length)-1,[]);return out;
  }
  function pairings(m,cover,ban){
    const aligned=(a,b)=>cover.every(c=>bit(c[0],a)===bit(c[0],b)&&(!bit(c[0],a)||a!==b||c[1]>1));
    function allowed(i,j,z){
      const e=m.leaves[i],f=m.leaves[j];
      if(ban==="half"&&e.g===0&&f.g===0&&e.row===f.row&&z)return false;
      if(ban==="anchor"&&e.g<2&&e.g===f.g&&!z)return false;
      if(ban==="cut"&&bit(1,e.g)!==bit(1,f.g))return false;
      return aligned(e.a,z?f.b:f.a)&&aligned(e.b,z?f.a:f.b);
    }
    let out=[];
    function visit(left,prior){
      if(left.length===0){out.push(prior);return;}
      const i=left[0];
      for(let k=1;k<left.length;k++)for(let z=0;z<2;z++)if(allowed(i,left[k],z))visit(left.slice(1).filter((_,j)=>j!==k-1),[...prior,[i,left[k],z]]);
    }
    visit(m.leaves.map((_,i)=>i),[]);return out;
  }
  function factored(fixed,alts){
    const read=s=>{const m=/^(\d+)-(\d+)(F|R)$/.exec(s);return [+m[1],+m[2],m[3]==="R"?1:0];};
    const out=[];
    for(const alt of alts)for(let z=0;z<2;z++)out.push([...fixed.map(read),...alt.map(read),[1,10,z]].sort((a,b)=>a[0]-b[0]));
    return out;
  }
  const norm=a=>a.map(x=>JSON.stringify(x)).sort();
  const small=parse(smallText),sc=catalog(small);
  eq([small.sites.length,small.leaves.length],[12,12],"small input size");
  eq(sc.map(b=>b[0]),[297,642,644,656,704,1494,2902,3094,3142,3391,3439,3451,3453,3798],"small catalog");
  const cv=covers(small,sc);
  eq(cv.map(c=>c.map(b=>b[0])),[[297,3094,704],[297,3142,656]],"covers");
  eq(cv.map(c=>c.map(b=>b[1])),[[1,2,1],[1,2,1]],"limits");
  const weightLine=/def weights : List Weight := (.*)/.exec(smallText)[1];
  const weights=[...weightLine.matchAll(/#\[([-\d,]+)\]/g)].map(m=>m[1].split(",").map(Number));
  eq(weights,[[1,-1,-1,1,1,-1,-1],[0,0,-1,1,1,0,-1],[0,-1,0,1,1,0,-1]],"weights");
  const rows=[
    [0,"half",0,["0-3F","2-4F","9-11R"],[["5-7R","6-8R"],["5-8F","6-7F"]]],
    [1,"half",0,["0-5F","2-6F","9-11R"],[["3-7R","4-8R"],["3-8F","4-7F"]]],
    [0,"anchor",1,["0-2R","3-4R","9-11R"],[["5-7R","6-8R"],["5-8F","6-7F"]]],
    [1,"anchor",2,["0-2R","5-6R","9-11R"],[["3-7R","4-8R"],["3-8F","4-7F"]]]
  ];
  let checks=[];
  for(const [ci,ban,wi,fix,alts] of rows){
    const ps=pairings(small,cv[ci],ban);
    eq(norm(ps),norm(factored(fix,alts)),"paper table "+ci+" "+ban);
    const y=weights[wi],u=sum(y.slice(0,3)),v=sum(y.slice(3,7));
    if(!(3*u+2*v<0&&2*u+v<0))throw Error("strict boundary score");
    for(const pairs of ps)for(const [i,j] of pairs){
      const e=small.leaves[i],f=small.leaves[j];
      eq(e.sign*y[e.row]+f.sign*y[f.row],0,"zero pair coefficient");
    }
    checks.push({cover:ci+1,ban,pairings:ps.length,weight:wi+1});
  }
  for(const c of cv)eq(pairings(small,c,"cut").length,0,"cut obstruction");
  const heavy=parse(heavyText),hc=catalog(heavy);
  eq([heavy.sites.length,heavy.leaves.length,hc.length],[15,16,146],"heavy census");
  function saved(name){
    const line=guideText.split("\n").find(s=>s.includes("def "+name+" : List Block :="));
    if(!line)throw Error("missing "+name);
    return [...line.matchAll(/⟨(\d+),(\d+),(\d+)⟩/g)].map(m=>m.slice(1).map(Number));
  }
  const root=hc.filter(b=>bit(b[0],0));
  eq(root,saved("next42"),"root pivot complete list");
  const prior=saved("prior34");eq(prior,[[17687,1,25596]],"positive pivot prior");
  const positive=hc.filter(b=>b[1]>1&&prior.every(a=>joins(a,b)));
  eq(positive,saved("next34"),"positive pivot complete list");
  eq(positive,[[4128,2,3120]],"positive pivot child");
  return {small:{blocks:sc.length,covers:cv.length,table:checks,cutPairings:0},heavy:{blocks:hc.length,rootPivotChoices:root.length,positivePivotChoices:positive}};
}

const paths=[
  "PolygonDissection/ExteriorProfile173.lean",
  "PolygonDissection/ExteriorHeavyParts/S1P14L0Data.lean",
  "PolygonDissection/ExteriorHeavyParts/S1P14L0GuidedN32G8d5eb9fb8b85Empty.lean"
];
console.log(JSON.stringify(audit(...paths.map(p=>readFileSync(p,"utf8"))),null,2));
