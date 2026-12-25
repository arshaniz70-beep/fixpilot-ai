
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>FixPilot AI</title>
<style>
*{box-sizing:border-box}
body{
margin:0;background:#09111f;color:#eaf2ff;
font-family:Arial,sans-serif
}
header{
padding:25px 18px;background:#111e32;
border-bottom:1px solid #263954
}
h1{color:#43c9ff;margin:0}
header p{color:#9eafc9}
main{max-width:850px;margin:25px auto;padding:15px}
.card{
background:#14243b;border:1px solid #29415f;
border-radius:16px;padding:20px;margin-bottom:18px
}
h2{font-size:20px}
label{display:block;margin:14px 0 7px}
input,textarea,select{
width:100%;padding:13px;border-radius:9px;
border:1px solid #405878;background:#091629;
color:white;font-size:15px
}
textarea{min-height:110px;resize:vertical}
button{
width:100%;padding:14px;border:0;border-radius:9px;
background:#28b9ed;color:#041522;
font-weight:bold;font-size:16px;margin-top:16px
}
#result{
white-space:pre-wrap;line-height:1.8;
margin-top:20px;color:#d9eaff
}
.note{font-size:12px;color:#91a5c1;line-height:1.7}
footer{text-align:center;color:#7187a5;padding:25px}
</style>
</head>
<body>

<header>
<h1>FixPilot AI</h1>
<p>Intelligent Technical Troubleshooting</p>
</header>

<main>
<div class="card">
<h2>Technical Diagnostic Assistant</h2>
<p class="note">
Describe the equipment and its technical problem.
</p>

<label>Equipment Category</label>
<select id="category">
<option>Industrial Equipment</option>
<option>Medical Equipment</option>
<option>Electrical Systems</option>
<option>Laboratory Equipment</option>
<option>HVAC Systems</option>
<option>Automotive</option>
<option>Other</option>
</select>

<label>Equipment Model</label>
<input id="model" placeholder="Enter equipment model">

<label>Problem Description</label>
<textarea id="problem"
placeholder="Describe symptoms, error codes and measurements..."></textarea>

<label>Tests Already Performed</label>
<textarea id="tests"
placeholder="Describe tests and measured values..."></textarea>

<button onclick="analyze()">Analyze Problem</button>

<div id="result"></div>
</div>

<div class="card">
<h2>System Status</h2>
<p id="status">Prototype ready – AI model not connected yet.</p>
<p class="note">
This prototype does not replace official service manuals
or qualified technical inspection.
</p>
</div>
</main>

<footer>
FixPilot AI © 2026
</footer>

<script>
function analyze(){
const category=document.getElementById("category").value;
const model=document.getElementById("model").value;
const problem=document.getElementById("problem").value;
const tests=document.getElementById("tests").value;
const result=document.getElementById("result");

if(!problem.trim()){
result.innerText="Please describe the technical problem.";
return;
}

result.innerText=
"Diagnostic request received.\n\n"+
"Category: "+category+"\n"+
"Equipment: "+(model||"Not specified")+"\n\n"+
"Problem:\n"+problem+"\n\n"+
"Tests performed:\n"+(tests||"Not specified")+
"\n\nNext steps:\n"+
"1. Identify the exact equipment model.\n"+
"2. Check the manufacturer's service manual.\n"+
"3. Record relevant measurements and error codes.\n"+
"4. Compare results with official specifications.\n"+
"5. Avoid live electrical testing unless qualified.\n\n"+
"AI analysis is not connected yet.";
}
</script>
</body>
</html>
