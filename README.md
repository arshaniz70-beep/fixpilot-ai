# fixpilot-ai

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>FixPilot AI</title>
<style>
*{box-sizing:border-box}
body{margin:0;background:#09111f;color:#edf4ff;font-family:Arial}
header{padding:20px;background:#14243b}
h1{color:#43c9ff;margin:0}
main{max-width:800px;margin:auto;padding:15px}
.card{background:#14243b;padding:16px;border-radius:14px;margin:15px 0}
input,select,textarea{width:100%;padding:13px;margin:7px 0;background:#091629;color:white;border:1px solid #405878;border-radius:9px;font-size:16px}
#chat{height:48vh;min-height:300px;overflow:auto;background:#091629;padding:10px;border-radius:10px}
.msg{padding:12px;margin:9px 0;border-radius:10px;white-space:pre-wrap;line-height:1.6;overflow-wrap:anywhere}
.user{background:#174d70;margin-left:12%}
.bot{background:#23344c;margin-right:8%}
button{padding:13px;border:0;border-radius:9px;background:#28b9ed;font-weight:bold;font-size:15px}
#send{width:100%}
#status{color:#ffcf65;font-size:13px;line-height:1.6}
</style>
</head>
<body>
<header>
<h1>FixPilot AI</h1>
<p>Intelligent Technical Troubleshooting</p>
</header>
<main>
<div class="card">
<label>Equipment category</label>
<select id="category">
<option>Industrial Equipment</option>
<option>Medical Equipment</option>
<option>Electrical Systems</option>
<option>Laboratory Equipment</option>
<option>HVAC Systems</option>
<option>Automotive</option>
<option>Other</option>
</select>
<label>Equipment model</label>
<input id="model" placeholder="Equipment model">
</div>

<div class="card">
<h3>AI Technical Assistant</h3>
<div id="chat">
<div class="msg bot">Hello! I am FixPilot AI. Describe your technical problem to begin.</div>
</div>
<p id="status">AI model not loaded. Press Start AI to download and load it.</p>
<button id="start" onclick="startAI()">Start AI</button>
<textarea id="message" placeholder="Describe the equipment problem..."></textarea>
<button id="send" onclick="sendMessage()">Send message</button>
</div>
</main>

<script type="module">
import {CreateMLCEngine}
from "https://esm.run/@mlc-ai/web-llm";

const MODEL="Qwen2.5-0.5B-Instruct-q4f16_1-MLC";
let engine=null;
let history=[];

const status=document.getElementById("status");
const chat=document.getElementById("chat");

function addMessage(text,type){
 const div=document.createElement("div");
 div.className="msg "+type;
 div.textContent=text;
 chat.appendChild(div);
 chat.scrollTop=chat.scrollHeight;
}

window.startAI=async function(){
 if(engine)return;
 if(!navigator.gpu){
  status.textContent="WebGPU is not available in this browser.";
  return;
 }
 try{
  status.textContent="Downloading AI model. Please wait...";
  engine=await CreateMLCEngine(MODEL,{
   initProgressCallback:(p)=>{
    status.textContent=p.text;
   }
  });
  status.textContent="AI is ready.";
  document.getElementById("start").textContent="AI Ready";
 }catch(e){
  status.textContent="Could not load AI: "+e.message;
 }
};

window.sendMessage=async function(){
 const input=document.getElementById("message");
 const text=input.value.trim();
 if(!text)return;
 if(!engine){
  status.textContent="Please press Start AI first.";
  return;
 }
 input.value="";
 addMessage(text,"user");
 history.push({role:"user",content:text});
 document.getElementById("send").disabled=true;
 status.textContent="AI is thinking...";
 try{
  const result=await engine.chat.completions.create({
   messages:[
    {role:"system",content:
    "You are FixPilot AI, a careful technical troubleshooting assistant. Support industrial, electrical, medical, laboratory, HVAC and automotive equipment. Ask only one diagnostic question at a time. Separate observations, hypotheses and confirmed findings. Never invent specifications, pinouts or measurements. Ask for equipment model and service manual when needed. Never instruct unqualified users to work on live circuits or bypass safety interlocks. Medical equipment must be verified by qualified service personnel before clinical use. Give clear, practical, step-by-step guidance. Reply in the user's language."},
    ...history
   ],
   temperature:0.4,
   max_tokens:450
  });
  const answer=result.choices[0].message.content;
  history.push({role:"assistant",content:answer});
  addMessage(answer,"bot");
  status.textContent="AI ready.";
 }catch(e){
  status.textContent="Error: "+e.message;
  history.pop();
 }finally{
  document.getElementById("send").disabled=false;
 }
};
</script>
</body>
</html>
