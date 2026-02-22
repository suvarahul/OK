const shayari = {
  leave: {
    formal: [
      "With humble words I write today,\nA short leave please, I kindly pray.\nDuties await, I won't delay,\nI shall return without dismay.",
      "Health seeks rest for a little while,\nGrant me leave with your gentle smile.\nI'll come back with renewed light,\nReady to serve with fullest might."
    ],
    warm: [
      "A little pause to heal and rise,\nA small leave under caring skies.\nI'll be back with strength anew,\nWith grateful heart and work that's true.",
      "Life asks softly for some rest,\nA brief leave now would be the best.\nWith fresh spirit I shall return,\nWith more passion to learn and earn."
    ]
  },
  job: {
    formal: [
      "I bring my skills, my will, my aim,\nFor this role I sign my name.\nGrant me a chance and you shall see,\nSteady growth and integrity.",
      "Not just a post, a purpose I seek,\nTo learn, contribute, and technique.\nAccept my plea, let me begin,\nI'll honor this trust with discipline."
    ],
    warm: [
      "With hopeful heart I stand at your door,\nReady to learn and offer more.\nA chance from you will shape my way,\nI'll give my best every single day.",
      "Dreams and effort walk with me,\nIn this role my path I see.\nIf chosen, I will prove with art,\nSincere hard work and loyal heart."
    ]
  },
  scholarship: {
    formal: [
      "Books are my path, goals are my light,\nThrough every trial I choose to fight.\nSupport my study with your grace,\nI'll rise with honor, pace by pace.",
      "With disciplined steps and eager mind,\nIn learning's road my joy I find.\nGrant this aid, I'll make it true,\nAnd build results that honor you."
    ],
    warm: [
      "I carry hope in every page,\nA brighter future is my stage.\nYour support can lift my dream,\nAnd help my efforts glow and gleam.",
      "From modest means but strong intent,\nOn learning's road my days are spent.\nA scholarship from you today,\nCan light my long and worthy way."
    ]
  }
};

const typeSelect = document.querySelector('#type');
const recipientInput = document.querySelector('#recipient');
const senderInput = document.querySelector('#sender');
const durationInput = document.querySelector('#duration');
const toneSelect = document.querySelector('#tone');
const reasonInput = document.querySelector('#reason');
const output = document.querySelector('#output');
const form = document.querySelector('#app-form');
const copyBtn = document.querySelector('#copy');

function randomLine(type, tone) {
  const options = shayari[type][tone];
  return options[Math.floor(Math.random() * options.length)];
}

function subjectFor(type) {
  if (type === 'leave') return 'Subject: Request for Leave';
  if (type === 'job') return 'Subject: Application for Job Opportunity';
  return 'Subject: Scholarship Application Request';
}

form.addEventListener('submit', (event) => {
  event.preventDefault();

  const type = typeSelect.value;
  const tone = toneSelect.value;
  const recipient = recipientInput.value.trim();
  const sender = senderInput.value.trim();
  const duration = durationInput.value.trim();
  const reason = reasonInput.value.trim();

  const shayariLine = randomLine(type, tone);
  const durationLine = duration ? `Duration: ${duration}` : '';

  const application =
`${subjectFor(type)}

To,
${recipient}

Respected Sir/Ma'am,

${shayariLine}

I am writing this application regarding: ${reason}.
${durationLine}
Kindly consider my request. I shall remain grateful for your support.

Sincerely,
${sender}`;

  output.textContent = application;
});

copyBtn.addEventListener('click', async () => {
  try {
    await navigator.clipboard.writeText(output.textContent);
    const original = copyBtn.textContent;
    copyBtn.textContent = 'Copied!';
    setTimeout(() => {
      copyBtn.textContent = original;
    }, 1200);
  } catch {
    alert('Clipboard access failed. Please copy manually.');
  }
});
