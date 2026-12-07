import './styles.css';

const base = import.meta.env.BASE_URL;

const apkUrl = 'https://github.com/dcg0/Pocketgame/releases/download/v1.2.2/PoketGame-1.2.2.apk';
const labUrl = 'https://dcg0.github.io/El-laboratorio/';
const initialStoryGallery = Array.from({ length: 9 }, (_, index) => {
  const number = index + 3;
  return `<figure><img src="${base}story-sequence/${number}.jpg" alt="Imagen ${number} del archivo de Mew y Mewtwo" loading="lazy" decoding="async" /><figcaption>ARCHIVO ${String(number).padStart(2, '0')} / SECUENCIA</figcaption></figure>`;
}).join('');

document.querySelector('#root').innerHTML = `
  <div class="site-shell">
    <div class="scanlines"></div>
    <a class="skip-link" href="#inicio">Saltar al contenido principal</a>
    <header class="topbar" aria-label="Barra superior de PocketGame">
      <a class="wordmark" href="#inicio" aria-label="PocketGame inicio"><img class="logo-mark" src="${base}pokeball-mark.svg" alt="" /> POCKET<span>GAME</span></a>
      <div class="system-state" role="status"><span class="pulse-dot" aria-hidden="true"></span> SISTEMA ACTIVO / 2026</div>
      <nav class="site-nav" aria-label="Navegación de PocketGame"><a href="#historia-profesor">HISTORIA</a><a href="#historia-inicial">ARCHIVO</a><a href="#equipo">EQUIPO</a><a href="#batallas">BATALLAS</a></nav>
      <a class="lab-mini" href="${labUrl}" target="_blank" rel="noopener noreferrer" aria-label="Abrir Laboratorio DC en una pestaña nueva">LABORATORIO DC ↗</a>
    </header>

    <section class="lab-intro" aria-label="Laboratorio DC">
      <div class="lab-intro-image"><img src="${base}laboratorio-dc.png" alt="Escena del laboratorio DC con el científico y la cápsula de una criatura" /><div class="lab-intro-stamp">DC LAB / ARCHIVE 001</div></div>
      <div class="lab-intro-video"><div class="video-heading"><span class="eyebrow">TRANSMISIÓN ENTRANTE / DRIVE FILE</span><h2>Así comienza<br /><span>la señal.</span></h2><p>Una mirada al laboratorio donde todo empieza.</p></div><video controls playsinline preload="metadata" aria-label="Video del laboratorio DC" poster="${base}laboratorio-dc.png"><source src="${base}game-assets/laboratorio.mp4" type="video/mp4" />Tu navegador no puede reproducir este video.</video><div class="voice-sequence"><button class="voice-button" id="voice-sequence-button" type="button" aria-label="Reproducir narración femenina de la historia general" aria-controls="sequence-viewer" aria-describedby="voice-sequence-status"><span aria-hidden="true">▶</span> HISTORIA 1 · ESCUCHAR</button><audio id="voice-sequence-audio" preload="metadata" aria-label="Narración femenina de PocketGame" src="${base}audio/pocketgame-narracion-femenina.wav"></audio><p id="voice-sequence-status" class="voice-sequence-status" role="status" aria-live="polite">Voz femenina · secuencia visual del laboratorio</p><div class="sequence-viewer" id="sequence-viewer" role="region" aria-label="Secuencia visual de la historia general" aria-live="polite"><img src="${base}game-assets/arena1.png" alt="Secuencia visual PocketGame" /><span>IMAGEN 01 / DRIVE SEQUENCE</span></div></div></div>
    </section>

    <main id="inicio" tabindex="-1" aria-label="Contenido principal de PocketGame">
      <section class="hero section-frame">
        <div class="hero-copy">
          <p class="eyebrow">DC LABORATORY // PROTOCOLO PG-01</p>
          <h1>Pocket<br /><em>Game</em></h1>
          <p class="site-subtitle">DC Laboratory</p>
          <p class="hero-lead">Dos poderosos Pokémon escapan del laboratorio. Tres jóvenes son elegidos por su tío DC para esta aventura: PocketGame.</p>
          <div class="hero-actions">
            <a class="lab-btn neon-button" href="${labUrl}" target="_blank" rel="noopener noreferrer" aria-label="Abrir Laboratorio DC en una pestaña nueva">LABORATORIO DC <span aria-hidden="true">↗</span></a>
          </div>
          <div class="terminal-readout"><span>root@pocketgame:~$</span> launch adventure --arena<br /><b>✓ enlace establecido · tu partida comienza aquí</b></div>
        </div>
        <div class="hero-art art-card">
          <img src="${base}game-assets/cover.png" alt="Adrián, Ángel y Alien Alien frente a la entrada de la arena" />
          <div class="image-tag top-tag">ORIGIN POINT <b>001</b></div>
          <div class="image-tag bottom-tag">CREATURE SIGNAL <b>DETECTED</b></div>
        </div>
      </section>

      <section class="story section-frame">
        <div class="section-kicker">01 / LA SEÑAL</div>
        <div class="story-grid">
          <div><h2>Todo empieza<br /><span>en el laboratorio DC.</span></h2></div>
          <div class="story-copy"><p>Una señal desconocida atraviesa los monitores y tiñe de azul los pasillos del laboratorio. El aire huele a metal caliente, las cápsulas vibran bajo la luz roja de emergencia y, en el corazón del complejo, tres jóvenes reciben su primera criatura y el mapa de una región que nadie ha explorado. No han llegado por casualidad: su tío DC los reunió porque cada uno puede escuchar una parte distinta de la señal.</p><p>Su misión es cruzar cañones de cristal, senderos cubiertos de niebla y arenas donde el suelo parece guardar memoria. Mientras siguen el rastro de Mew y Mewtwo, deberán decidir cuándo avanzar, cuándo confiar y qué están dispuestos a arriesgar para descubrir por qué el laboratorio los eligió.</p><a class="text-link" href="#equipo">conoce al equipo <span>↓</span></a></div>
        </div>
      </section>

      <section class="archive-story section-frame" id="historia-profesor">
        <div class="section-kicker">02 / HISTORIA TRANSMITIDA</div>
        <div class="archive-story-heading"><div><h2>Mewtwo y el<br /><span>Profesor DC.</span></h2></div><p>Video, voz femenina e imágenes en orden. La historia se cuenta en movimiento.</p></div>
        <div class="narration-stage">
          <div class="archive-viewer" id="archive-viewer" role="region" aria-label="Video e imágenes de la historia de Mewtwo y el Profesor DC" aria-live="polite"><video controls muted playsinline preload="metadata" poster="${base}story-sequence/1.png" aria-label="Video de Mewtwo y el Profesor DC"><source src="${base}story-sequence/2.mp4" type="video/mp4" /></video><span>ARCHIVO 02 / MEWTWO</span></div>
          <div class="narration-controls"><button class="archive-play-button" id="archive-play-button" type="button" aria-label="Reproducir video y narración completa del profesor, Mew y Mewtwo" aria-controls="archive-viewer" aria-describedby="archive-status"><span aria-hidden="true">▶</span> REPRODUCIR HISTORIA</button><p class="archive-status" id="archive-status" role="status" aria-live="polite">Video 02 → imágenes 03–11 → narración</p></div>
        </div>
        <audio id="archive-audio" preload="metadata" aria-label="Narración femenina de la historia del profesor, Mew y Mewtwo" src="${base}audio/historia-profesor-mew-mewtwo-final.wav"></audio>
      </section>

      <section class="initial-story section-frame" id="historia-inicial" aria-labelledby="initial-story-title">
        <div class="section-kicker">03 / MEMORIA FUNDADORA</div>
        <div class="initial-story-heading"><div><h2 id="initial-story-title">La historia<br /><span>inicial.</span></h2></div><p>La voz narra la historia del Profesor y Mewtwo mientras la galería transmite cada recuerdo.</p></div>
        <div class="initial-story-layout narration-layout">
          <article class="initial-story-copy narration-copy">
            <p class="sr-only">El Profesor y Mewtwo se conocieron cuando eran niños y formaron un equipo especial. Quince años después se reencontraron en el Proyecto 987. El Profesor ayudó a Mewtwo a escapar y después construyó su propio laboratorio para proteger a los Pokémon sin violencia. Así comienza la aventura de Adrián, Ailen y Ángel.</p>
            <div class="story-keys"><h3>Claves de la señal</h3><p class="sr-only">angelin cara de calcetin, 1, 2, 3, 4, 000, 123, 321, 789 y 986.</p><span aria-hidden="true">angelin cara de calcetin<br />1<br />2<br />3<br />4<br />000<br />123<br />321<br />789<br />986</span></div>
            <button class="initial-story-button" id="initial-story-button" type="button" aria-controls="initial-story-status" aria-describedby="initial-story-status"><span aria-hidden="true">📖</span> ESCUCHAR HISTORIA Y CLAVES</button>
            <p class="initial-story-status" id="initial-story-status" role="status" aria-live="polite">Narración femenina lista · las imágenes acompañan el relato</p>
          </article>
        </div>
      </section>

      <section class="cast section-frame" id="equipo">
        <div class="section-kicker">04 / LOS TRES ELEGIDOS</div>
        <div class="cast-heading"><h2>Adrián,<br /><span>Ailen y Ángel.</span></h2><p>Tres rutas, muchos Pokémon y una misma aventura. Conoce al equipo en imágenes.</p></div>
        <div class="character-list character-gallery">
          <article class="character character-card"><img src="${base}game-assets/adrian-card.jpg" alt="Adrián acompañado por muchos Pokémon" /><div><span class="char-number">01 / ADRIÁN</span><h3>El estratega</h3><p>Observador y sereno, estudia el terreno antes de dar el siguiente paso.</p></div></article>
          <article class="character character-card active"><img src="${base}game-assets/ailen-card.jpg" alt="Ailen acompañada por muchos Pokémon" /><div><span class="char-number">02 / AILEN</span><h3>La guardiana</h3><p>Valiente y empática, convierte cada señal en una oportunidad para avanzar.</p></div></article>
          <article class="character character-card"><img src="${base}game-assets/angel-card.jpg" alt="Ángel acompañado por muchos Pokémon" /><div><span class="char-number">03 / ÁNGEL</span><h3>La chispa</h3><p>Entusiasta e impredecible, encuentra una salida cuando la arena parece cerrarse.</p></div></article>
        </div>
      </section>

      <section class="battle-gallery section-frame" id="batallas">
        <div class="section-kicker">05 / AVENTURA EN LA ARENA</div>
        <div class="battle-gallery-heading"><h2>La señal<br /><span>continúa.</span></h2><p>Imágenes compactas, color y criaturas alrededor del equipo. La aventura sigue después del laboratorio.</p></div>
        <div class="battle-grid compact-battle-grid"><article class="battle-card"><img src="${base}game-assets/adrian-battle.jpg" alt="Adrián y sus Pokémon en la aventura" /><div><span>RUTA / 01</span><strong>Adrián abre el camino.</strong></div></article><article class="battle-card"><img src="${base}game-assets/ailen-battle.jpg" alt="Ailen y sus Pokémon en la aventura" /><div><span>RUTA / 02</span><strong>Ailen protege la señal.</strong></div></article><article class="battle-card"><img src="${base}game-assets/angel-battle.jpg" alt="Ángel y sus Pokémon en la aventura" /><div><span>RUTA / 03</span><strong>Ángel enciende la arena.</strong></div></article></div>
      </section>

      <section class="final-cta section-frame">
        <p class="eyebrow">POCKETGAME // OPEN BETA SIGNAL</p><h2>Tu primera<br /><em>criatura te espera.</em></h2><p>Descarga el APK, cruza la puerta del laboratorio y escribe tu propia ruta en la arena. La señal ya despertó; ahora la historia necesita tus decisiones.</p><a class="download-btn neon-button" href="${apkUrl}" download="PoketGame-1.2.2.apk"><span>↓</span> DESCARGAR JUEGO ANDROID</a><img class="download-mark" src="${base}game-assets/pocketgame-download-mark.png" alt="Pokébola azul y roja de PocketGame" /><a class="download-image-link" href="${apkUrl}" download="PoketGame-1.2.2.apk" aria-label="Descargar PoketGame 1.2.2 para Android"><img src="${base}game-assets/pocketgame-apk-download.png" alt="PocketGame Laboratorio DC: tocar para descargar el juego Android" /></a>
      </section>
    </main>

    <footer><span>POCKETGAME / DC LABORATORY</span><span>APK ANDROID · v1.2.2</span><a href="https://github.com/dcg0/Pocketgame" target="_blank" rel="noopener noreferrer">IR AL REPOSITORIO ↗</a><a href="${labUrl}" target="_blank" rel="noopener noreferrer">IR AL LABORATORIO DC ↗</a><a class="qr-download" href="${base}game-assets/pocketgame-qr-link.png" download="PocketGame-QR.png" aria-label="Descargar código QR de PocketGame"><img src="${base}game-assets/pocketgame-qr-link.png" alt="Código QR descargable para abrir PocketGame" /><span>DESCARGAR QR</span></a></footer>
  </div>
`;


const sequenceButton = document.querySelector('#voice-sequence-button');
const sequenceAudio = document.querySelector('#voice-sequence-audio');
const sequenceStatus = document.querySelector('#voice-sequence-status');
const sequenceViewer = document.querySelector('#sequence-viewer');
const sequenceImages = [
  { src: `${base}game-assets/arena1.png`, alt: 'Exploración de la primera arena', label: 'IMAGEN 01 / EXPLORACIÓN' },
  { src: `${base}game-assets/arena2.png`, alt: 'Equipo frente a una arena de combate', label: 'IMAGEN 02 / SEÑAL DE ARENA' },
  { src: `${base}game-assets/arena3.jpg`, alt: 'Batalla de criaturas de fuego y agua', label: 'IMAGEN 03 / BATALLA' },
  { src: `${base}game-assets/arena4.jpg`, alt: 'Batalla nocturna en la arena', label: 'IMAGEN 04 / BATALLA NOCTURNA' },
];
const narration = 'Bienvenido a PocketGame. Todo comienza en el laboratorio DC. Dos poderosos Pokémon escapan del laboratorio. Adrián, Ángel y Alien Alien son elegidos por su tío DC para seguir la señal, explorar nuevas arenas y enfrentar criaturas increíbles. Tu aventura comienza ahora.';
let sequenceTimer;

function selectFemaleSpanishVoice(voices) {
  return voices.find((voice) => /es[-_](MX|419|ES|US)/i.test(voice.lang) && /female|mujer|paulina|monica|luciana|sofia|helena|laura|carmen/i.test(voice.name))
    || voices.find((voice) => /^es[-_]/i.test(voice.lang) && /female|mujer|paulina|monica|luciana|sofia|helena|laura|carmen/i.test(voice.name))
    || voices.find((voice) => /^es[-_]/i.test(voice.lang))
    || voices.find((voice) => /female|mujer/i.test(voice.name));
}

function showSequenceImage(index) {
  const item = sequenceImages[index % sequenceImages.length];
  sequenceViewer.innerHTML = `<img src="${item.src}" alt="${item.alt}" /><span>${item.label}</span>`;
}

function playBrowserVoiceFallback() {
  if (!('speechSynthesis' in window)) return Promise.reject(new Error('speech-unavailable'));
  return new Promise((resolve, reject) => {
    const speak = () => {
      const utterance = new SpeechSynthesisUtterance(narration);
      utterance.lang = 'es-MX';
      utterance.rate = 0.92;
      utterance.pitch = 1.08;
      const voice = selectFemaleSpanishVoice(window.speechSynthesis.getVoices());
      if (voice) utterance.voice = voice;
      utterance.onstart = () => { sequenceStatus.textContent = 'Reproduciendo voz del navegador · imágenes en orden'; resolve(); };
      utterance.onerror = () => reject(new Error('speech-error'));
      window.speechSynthesis.speak(utterance);
    };
    if (window.speechSynthesis.getVoices().length) speak();
    else window.speechSynthesis.addEventListener('voiceschanged', speak, { once: true });
  });
}

sequenceAudio?.addEventListener('ended', () => {
  clearInterval(sequenceTimer);
  sequenceStatus.textContent = 'Narración completada · vuelve a pulsar para reproducirla';
});

sequenceButton?.addEventListener('click', () => {
  window.speechSynthesis?.cancel();
  clearInterval(sequenceTimer);
  let index = 0;
  showSequenceImage(index);
  sequenceTimer = window.setInterval(() => {
    index += 1;
    if (index >= sequenceImages.length) {
      clearInterval(sequenceTimer);
      return;
    }
    showSequenceImage(index);
  }, 3200);

  if (sequenceAudio) {
    sequenceAudio.currentTime = 0;
    sequenceAudio.play()
      .then(() => { sequenceStatus.textContent = 'Reproduciendo voz femenina · imágenes en orden'; })
      .catch(() => playBrowserVoiceFallback().catch(() => {
        sequenceStatus.textContent = 'La secuencia visual continúa; el navegador bloqueó el audio.';
      }));
  } else {
    playBrowserVoiceFallback().catch(() => {
      sequenceStatus.textContent = 'La secuencia visual continúa; el navegador no tiene voz disponible.';
    });
  }
});


const archiveButton = document.querySelector('#archive-play-button');
const archiveAudio = document.querySelector('#archive-audio');
const archiveStatus = document.querySelector('#archive-status');
const archiveViewer = document.querySelector('#archive-viewer');
const archiveMedia = [
  { type: 'image', src: `${base}story-sequence/1.png`, alt: 'El profesor frente a la cámara del laboratorio DC', label: 'ARCHIVO 01 / EL PROFESOR' },
  { type: 'video', src: `${base}story-sequence/2.mp4`, alt: 'Video del experimento del laboratorio DC', label: 'ARCHIVO 02 / SEÑAL ENTRANTE' },
  ...Array.from({ length: 9 }, (_, index) => ({ type: 'image', src: `${base}story-sequence/${index + 3}.jpg`, alt: `Imagen ${index + 3} del archivo de Mew y Mewtwo`, label: `ARCHIVO ${String(index + 3).padStart(2, '0')} / FUGA` })),
];
let archiveTimer;
let archiveIndex = 0;

function renderArchiveMedia(index) {
  const item = archiveMedia[index];
  if (item.type === 'video') {
    archiveViewer.innerHTML = `<video autoplay muted playsinline aria-label="${item.alt}"><source src="${item.src}" type="video/mp4" /></video><span>${item.label}</span>`;
    archiveViewer.querySelector('video')?.play().catch(() => {});
  } else {
    archiveViewer.innerHTML = `<img src="${item.src}" alt="${item.alt}" /><span>${item.label}</span>`;
  }
}

function startArchiveNarration() {
  archiveIndex = 2;
  renderArchiveMedia(archiveIndex);
  archiveStatus.textContent = 'Imagen 03 · narración femenina iniciada';
  const imageCount = archiveMedia.length - 2;
  const remainingNarration = archiveAudio?.duration > 0 ? Math.max(1000, (archiveAudio.duration - archiveAudio.currentTime) * 1000) : 50400;
  const imageInterval = remainingNarration / imageCount;
  archiveTimer = window.setInterval(() => {
    archiveIndex += 1;
    if (archiveIndex >= archiveMedia.length) {
      clearInterval(archiveTimer);
      return;
    }
    renderArchiveMedia(archiveIndex);
  }, imageInterval);
}

function playArchiveVideoThenNarration() {
  archiveIndex = 1;
  renderArchiveMedia(archiveIndex);
  archiveStatus.textContent = 'Video 02 · la narración comenzará al terminar';
  const video = archiveViewer.querySelector('video');
  if (!video) {
    window.setTimeout(startArchiveNarration, 3600);
    return;
  }
  video.addEventListener('ended', startArchiveNarration, { once: true });
  video.addEventListener('error', () => window.setTimeout(startArchiveNarration, 1000), { once: true });
}

archiveButton?.addEventListener('click', () => {
  clearInterval(archiveTimer);
  archiveAudio?.pause();
  if (archiveAudio) archiveAudio.currentTime = 0;
  archiveIndex = 0;
  renderArchiveMedia(archiveIndex);
  archiveStatus.textContent = 'Imagen 01 · narración activada · preparando video 02';
  archiveAudio?.play().then(() => {
    archiveStatus.textContent = 'Narración activa · video 02 en preparación';
  }).catch(() => {
    archiveStatus.textContent = 'Pulsa otra vez para permitir la narración';
  });
  window.setTimeout(playArchiveVideoThenNarration, 3600);
});

archiveAudio?.addEventListener('ended', () => {
  clearInterval(archiveTimer);
  archiveStatus.textContent = 'Historia completa terminada · archivo 01 → 11';
});

const initialStoryButton = document.querySelector('#initial-story-button');
const initialStoryStatus = document.querySelector('#initial-story-status');
const initialStoryNarration = `El Profesor y Mewtwo se conocieron cuando eran niños; tenían la misma edad. Al Profesor no le gustaba capturar Pokémon, tenía otros ideales, y Mewtwo se llevaba bien con él porque tampoco quería ser capturado ni vivir dentro de una esfera siguiendo órdenes. Así formaron un equipo especial. Nadie se metía con ellos: eran muy listos y, con el poder de Mewtwo, nadie se atrevía a molestarlos. Con el tiempo, el Profesor perdió contacto con Mewtwo y poco a poco se olvidó de él. Jamás imaginó que quince años después lo encontraría en un laboratorio donde él mismo trabajaba. Al revisar los registros, descubrió el Proyecto 987: Arma Pokémon. Cuando se vieron, se reconocieron al instante. Mewtwo le habló telepáticamente: Tú también eres parte de esto. El Profesor le dijo: Cállate, yo no sabía nada de esto. Te ayudaré a escapar. Espera el momento indicado, déjame pensar. Pero Mewtwo no esperó. En cuanto el Profesor liberó a Mew, se abrazaron con alegría y se apresuraron hacia la salida. Debían hacerlo en silencio para no activar las alarmas. Sin embargo, al abrir la cápsula y apagar los rayos que mantenían a Mewtwo inmovilizado, este, lleno de confusión y furia, atacó. No había otra opción: o lo sacaba por la fuerza o tendría que devolverlo a la cápsula. Así que, a regañadientes, el Profesor aprovechó que estaba débil y tuvo que golpearlo hasta sacarlo del complejo. No quería hacerlo, pero era la única forma de salvarlo. Desde ese día, el Profesor decidió construir su propio laboratorio con un propósito claro y firme: mejorar a los Pokémon sin experimentos, sin modificaciones artificiales y sin violencia. Únicamente a través del estudio, el entrenamiento respetuoso y el cuidado genuino. Más avanzado y con mejor tecnología, pero dedicado a proteger y comprender, no a alterar ni explotar. Comenzó a prepararse para el futuro, reclutando a jóvenes valientes que entrenaran a sus Pokémon con respeto y sabiduría. Porque sabía que algún día Mewtwo podría volver, y cuando eso ocurriera, debían estar listos. Y así comienza la gran aventura de Adrián, Ailen y Ángel. Ahora escucha las claves: angelin cara de calcetin; uno, dos, tres, cuatro; cero cero cero; uno dos tres; tres dos uno; siete ocho nueve; nueve ocho seis.`;

initialStoryButton?.addEventListener('click', () => {
  if (!('speechSynthesis' in window)) {
    initialStoryStatus.textContent = 'La narración no está disponible en este navegador; lee la historia y las claves en pantalla.';
    return;
  }
  window.speechSynthesis.cancel();
  const speakInitialStory = () => {
    const utterance = new SpeechSynthesisUtterance(initialStoryNarration);
    utterance.lang = 'es-MX';
    utterance.rate = 0.9;
    utterance.pitch = 1.08;
    const voice = selectFemaleSpanishVoice(window.speechSynthesis.getVoices());
    if (voice) utterance.voice = voice;
    utterance.onstart = () => { initialStoryStatus.textContent = 'Reproduciendo voz femenina · al final se dictarán las claves'; };
    utterance.onend = () => { initialStoryStatus.textContent = 'Historia y claves completadas · vuelve a pulsar para escucharla'; };
    utterance.onerror = () => { initialStoryStatus.textContent = 'La narración fue bloqueada; pulsa otra vez para permitir el audio.'; };
    window.speechSynthesis.speak(utterance);
  };
  if (window.speechSynthesis.getVoices().length) speakInitialStory();
  else window.speechSynthesis.addEventListener('voiceschanged', speakInitialStory, { once: true });
});
