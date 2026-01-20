<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Spelling Practice Game</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background: #f4f6fb;
    text-align: center;
    padding: 20px;
  }
  .game-box {
    background: white;
    padding: 20px;
    max-width: 400px;
    margin: auto;
    border-radius: 12px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
  }
  input {
    padding: 10px;
    width: 80%;
    font-size: 18px;
    margin-top: 10px;
  }
  button {
    padding: 10px 15px;
    margin: 10px;
    font-size: 16px;
    border: none;
    border-radius: 8px;
    background: #4CAF50;
    color: white;
    cursor: pointer;
  }
  button:hover {
    background: #45a049;
  }
  .feedback {
    font-size: 20px;
    margin-top: 10px;
  }
</style>
</head>
<body>

<div class="game-box">
  <h2>Spelling Game</h2>
  <p id="clue"></p>

  <input type="text" id="answer" placeholder="Type the spelling here">
  <br>

  <button onclick="checkAnswer()">Check</button>
  <button onclick="nextWord()">Next</button>
  <button onclick="speakWord()">🔊 Hear Word</button>

  <div class="feedback" id="feedback"></div>
</div>

<script>
const words = [
  {word: "boldly", clue: "She spoke _____ in front of the class."},
  {word: "cheerfully", clue: "He smiled and waved _____."},
  {word: "noisily", clue: "The children laughed _____."},
  {word: "lazily", clue: "The cat stretched _____ in the sun."},
  {word: "probably", clue: "I will _____ finish my homework tonight."},
  {word: "bubbly", clue: "She has a _____ personality."},
  {word: "optically", clue: "The lenses were tested _____."},
  {word: "physically", clue: "He is _____ strong."},
  {word: "recognise", clue: "Can you _____ this word?"},
  {word: "criticise", clue: "Do not _____ others unkindly."}
];

let current = 0;

function loadWord() {
  document.getElementById("clue").innerText = words[current].clue;
  document.getElementById("answer").value = "";
  document.getElementById("feedback").innerText = "";
}

function checkAnswer() {
  const userAnswer = document.getElementById("answer").value.toLowerCase().trim();
  if (userAnswer === words[current].word) {
    document.getElementById("feedback").innerText = "✅ Correct!";
  } else {
    document.getElementById("feedback").innerText = "❌ Try again";
  }
}

function nextWord() {
  current = (current + 1) % words.length;
  loadWord();
}

function speakWord() {
  const utterance = new SpeechSynthesisUtterance(words[current].word);
  speechSynthesis.speak(utterance);
}

loadWord();
</script>

</body>
</html>
