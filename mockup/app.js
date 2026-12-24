(() => {
  const I = {
    home: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><path d="M4 10.5 12 4l8 6.5V20a1 1 0 0 1-1 1h-5v-6H10v6H5a1 1 0 0 1-1-1v-9.5Z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg>',
    discover: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><circle cx="11" cy="11" r="6.2" stroke="currentColor" stroke-width="1.7"/><path d="m16 16 4 4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>',
    library: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><path d="M6 5h9a2 2 0 0 1 2 2v13l-6.5-3L4 20V7a2 2 0 0 1 2-2Z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg>',
    queue: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><path d="M4 7h12M4 12h16M4 17h10" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="m16 15 4 2.5-4 2.5v-5Z" fill="currentColor"/></svg>',
    downloads: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M12 4v11m0 0 4-4m-4 4-4-4M5 19h14" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    history: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M4.5 12a7.5 7.5 0 1 0 2.2-5.3" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="M4 5v4h4M12 8v4.2L15 14" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    settings: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M4 8h10M18 8h2M4 16h2M10 16h10" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><circle cx="16" cy="8" r="2.1" stroke="currentColor" stroke-width="1.7"/><circle cx="8" cy="16" r="2.1" stroke="currentColor" stroke-width="1.7"/></svg>',
    play: '<svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M8 6.8v10.4L18 12 8 6.8Z"/></svg>',
    pause: '<svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="M7 6h3.4v12H7V6Zm6.6 0H17v12h-3.4V6Z"/></svg>',
    plus: '<svg width="18" height="18" viewBox="0 0 24 24" fill="none"><path d="M12 5v14M5 12h14" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>',
    back: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M15 5 8 12l7 7" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    more: '<svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><circle cx="6" cy="12" r="1.6"/><circle cx="12" cy="12" r="1.6"/><circle cx="18" cy="12" r="1.6"/></svg>',
    close: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="m7 7 10 10M17 7 7 17" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>',
    down: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><path d="m6 9 6 6 6-6" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>',
    star: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="m12 4 2.3 4.8 5.2.7-3.8 3.6.9 5.2L12 16.8 7.4 18.3l.9-5.2L4.5 9.5l5.2-.7L12 4Z" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"/></svg>',
    starFill: '<svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor"><path d="m12 4 2.3 4.8 5.2.7-3.8 3.6.9 5.2L12 16.8 7.4 18.3l.9-5.2L4.5 9.5l5.2-.7L12 4Z"/></svg>',
    search: '<svg width="18" height="18" viewBox="0 0 24 24" fill="none"><circle cx="11" cy="11" r="6.2" stroke="currentColor" stroke-width="1.7"/><path d="m16 16 4 4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>',
    rss: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><circle cx="6.2" cy="17.8" r="1.5" fill="currentColor"/><path d="M5 11.2A7.8 7.8 0 0 1 12.8 19M5 6.4A12.6 12.6 0 0 1 17.6 19" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>',
    file: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M7 4h7l5 5v11a1 1 0 0 1-1 1H7a1 1 0 0 1-1-1V5a1 1 0 0 1 1-1Z" stroke="currentColor" stroke-width="1.7"/><path d="M14 4v5h5" stroke="currentColor" stroke-width="1.7"/></svg>',
    chev: '<svg width="18" height="18" viewBox="0 0 24 24" fill="none"><path d="m9 6 6 6-6 6" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>',
    drag: '<svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"><circle cx="9" cy="7" r="1.3"/><circle cx="15" cy="7" r="1.3"/><circle cx="9" cy="12" r="1.3"/><circle cx="15" cy="12" r="1.3"/><circle cx="9" cy="17" r="1.3"/><circle cx="15" cy="17" r="1.3"/></svg>',
    skipBack: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><path d="M8 7v4H4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="M5.2 11A7 7 0 1 1 6 16.5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><text x="12" y="14.5" text-anchor="middle" font-size="7" font-family="Segoe UI, sans-serif" fill="currentColor">10</text></svg>',
    skipFwd: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><path d="M16 7v4h4" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="M18.8 11A7 7 0 1 0 18 16.5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><text x="12" y="14.5" text-anchor="middle" font-size="7" font-family="Segoe UI, sans-serif" fill="currentColor">30</text></svg>',
    next: '<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><path d="M6 6.8v10.4L14.5 12 6 6.8ZM16 7h2.2v10H16V7Z"/></svg>',
    prev: '<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><path d="M18 6.8v10.4L9.5 12 18 6.8ZM5.8 7H8v10H5.8V7Z"/></svg>',
    moon: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><path d="M15 5.2A7.2 7.2 0 1 0 18.8 15 5.6 5.6 0 0 1 15 5.2Z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg>',
    split: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><rect x="4" y="5" width="16" height="14" rx="2" stroke="currentColor" stroke-width="1.7"/><path d="M14 5v14" stroke="currentColor" stroke-width="1.7"/></svg>',
    radio: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none"><circle cx="12" cy="12" r="2.2" stroke="currentColor" stroke-width="1.7"/><path d="M7.4 16.6a6.4 6.4 0 0 1 9.2 0M5 19a9.8 9.8 0 0 1 14 0" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="M8 8.2 16 5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>',
    heart: '<svg width="18" height="18" viewBox="0 0 24 24" fill="none"><path d="M12 20s-7-4.4-7-9.2A3.8 3.8 0 0 1 12 8.2 3.8 3.8 0 0 1 19 10.8C19 15.6 12 20 12 20Z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg>',
    heartFill: '<svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"><path d="M12 20s-7-4.4-7-9.2A3.8 3.8 0 0 1 12 8.2 3.8 3.8 0 0 1 19 10.8C19 15.6 12 20 12 20Z"/></svg>',
    person: '<svg width="20" height="20" viewBox="0 0 24 24" fill="none"><circle cx="12" cy="8.2" r="3.2" stroke="currentColor" stroke-width="1.7"/><path d="M5.5 19.2c.8-3.2 3.3-5 6.5-5s5.7 1.8 6.5 5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>',
    grid: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none"><rect x="4" y="4" width="7" height="7" rx="1.4" stroke="currentColor" stroke-width="1.7"/><rect x="13" y="4" width="7" height="7" rx="1.4" stroke="currentColor" stroke-width="1.7"/><rect x="4" y="13" width="7" height="7" rx="1.4" stroke="currentColor" stroke-width="1.7"/><rect x="13" y="13" width="7" height="7" rx="1.4" stroke="currentColor" stroke-width="1.7"/></svg>',
    list: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none"><path d="M8 7h12M8 12h12M8 17h12M4 7h.01M4 12h.01M4 17h.01" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>',
    check: '<svg width="16" height="16" viewBox="0 0 24 24" fill="none"><path d="m5 12 5 5 9-10" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    refresh: '<svg width="18" height="18" viewBox="0 0 24 24" fill="none"><path d="M20 12a8 8 0 1 1-2.2-5.5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="M20 5v5h-5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
  };

  const palettes = [
    ["#1F3A5F", "#F2C14E"],
    ["#7A2E1D", "#F4D9B5"],
    ["#26332B", "#C9D8A8"],
    ["#14141A", "#9FB4FF"],
    ["#3B2A4D", "#F2B8A0"],
    ["#233D4D", "#FE7F2D"],
    ["#0F4C3A", "#E6F2C3"],
  ];

  const shows = [
    { id: "field", title: "Field Notes", author: "Mara Ellison", category: "Science", desc: "A weekly notebook from working scientists: methods, false starts, and the experiments that changed a field.", updated: 6 },
    { id: "long", title: "The Long Form", author: "Owen Hart", category: "Arts", desc: "Unhurried conversations with people who make things slowly — editors, builders, and night-shift thinkers.", updated: 5 },
    { id: "night", title: "Night Desk", author: "City Desk", category: "News", desc: "The last hour of the newsroom, reported without the morning rewrite.", updated: 4 },
    { id: "shop", title: "Workshop", author: "Lila Chen", category: "Arts", desc: "How objects get made: tools, tolerances, and the decisions you cannot see in the finished piece.", updated: 3 },
    { id: "signal", title: "Signal Path", author: "R. Adeyemi", category: "Technology", desc: "Infrastructure, protocols, and the quiet systems that keep networks honest.", updated: 2 },
    { id: "kitchen", title: "Kitchen Table", author: "Noor Rahman", category: "Food", desc: "Recipes as records of place — markets, seasons, and the people who cook after work.", updated: 1 },
  ];

  const discoverExtra = [
    { id: "climate", title: "The Climate Desk", author: "Helena Voss", category: "Science", feed: "https://feeds.example/climate" },
    { id: "type", title: "Type & Tension", author: "Jun Park", category: "Arts", feed: "https://feeds.example/type" },
    { id: "harbor", title: "Harbor Report", author: "Port Authority", category: "News", feed: "https://feeds.example/harbor" },
    { id: "lattice", title: "Lattice", author: "Mina Cho", category: "Technology", feed: "https://feeds.example/lattice" },
    { id: "soil", title: "Soil & Season", author: "Abe Okonkwo", category: "Food", feed: "https://feeds.example/soil" },
    { id: "archive", title: "Public Archive", author: "City Library", category: "History", feed: "https://feeds.example/archive" },
  ];

  const episodes = [
    ep("e1", "field", "The ice that remembers a drought", "12 Dec", 3120, true, true, true),
    ep("e2", "field", "What a failed assay still teaches", "5 Dec", 2760, true, false, false),
    ep("e3", "long", "Editing as a form of listening", "11 Dec", 4280, false, true, false),
    ep("e4", "night", "The overnight vote, counted twice", "12 Dec", 1980, false, false, true),
    ep("e5", "shop", "A chair joint that refuses glue", "9 Dec", 2540, false, true, false),
    ep("e6", "signal", "When the retry storm starts", "8 Dec", 3010, true, false, false),
    ep("e7", "kitchen", "Bitter greens, late market", "7 Dec", 2210, false, false, false),
    ep("e8", "long", "The draft that lived in a drawer", "28 Nov", 3900, false, false, false),
    ep("e9", "night", "After the hearing adjourned", "4 Dec", 2460, false, false, false),
    ep("e10", "signal", "A packet’s long way home", "1 Dec", 2880, false, true, true),
  ];

  function ep(id, showId, title, date, duration, transcript, video, chapters) {
    return {
      id, showId, title, date, duration,
      transcript, video, chapters,
      notes: "In this episode the hosts stay with one problem until it yields. 04:12 the first measurement. 18:40 a correction from the field. 31:05 what they would do differently.",
    };
  }

  const chapterMap = {
    e1: [["00:00", "Cold open"], ["04:12", "The core sample"], ["18:40", "A drought year"], ["31:05", "What the ice kept"]],
    e4: [["00:00", "Desk open"], ["06:20", "The second count"], ["14:10", "What changed overnight"]],
    e10: [["00:00", "Handshake"], ["09:30", "The long path"], ["22:00", "Arriving intact"]],
  };

  const countries = [
    { code: "ALL", name: "All Countries" },
    { code: "KE", name: "Kenya" },
    { code: "GB", name: "United Kingdom" },
    { code: "US", name: "United States" },
    { code: "DE", name: "Germany" },
    { code: "FR", name: "France" },
  ];

  const stations = [
    { id: "s1", name: "Capital FM Nairobi", country: "KE", countryName: "Kenya", city: "Nairobi", codec: "MP3", bitrate: 128 },
    { id: "s2", name: "Radio Citizen", country: "KE", countryName: "Kenya", city: "Nairobi", codec: "AAC", bitrate: 96 },
    { id: "s3", name: "BBC World Service", country: "GB", countryName: "United Kingdom", city: "London", codec: "MP3", bitrate: 128 },
    { id: "s4", name: "NTS Radio", country: "GB", countryName: "United Kingdom", city: "London", codec: "MP3", bitrate: 192 },
    { id: "s5", name: "KEXP", country: "US", countryName: "United States", city: "Seattle", codec: "MP3", bitrate: 128 },
    { id: "s6", name: "Deutschlandfunk", country: "DE", countryName: "Germany", city: "Cologne", codec: "MP3", bitrate: 128 },
    { id: "s7", name: "FIP", country: "FR", countryName: "France", city: "Paris", codec: "AAC", bitrate: 192 },
    { id: "s8", name: "Hot 96", country: "KE", countryName: "Kenya", city: "Nairobi", codec: "MP3", bitrate: 64 },
  ];

  const topics = ["Technology", "History", "Science", "Business", "Design", "News", "Comedy", "True Crime", "Health", "Finance", "Sports", "Philosophy", "Music", "Culture", "Fiction", "Education"];

  const transcriptLines = [
    [12, "The sample came up colder than the log suggested."],
    [48, "We logged the color before anyone spoke."],
    [96, "A drought year leaves a paler band, almost chalk."],
    [154, "If the ice remembers, the field notes have to as well."],
    [210, "That is the part we almost threw away."],
  ];

  const state = {
    route: "home",
    stack: [],
    showId: null,
    episodeId: null,
    homeFilter: "all",
    libTab: "shows",
    libQuery: "",
    libView: "grid",
    libSort: "recent",
    discoverQuery: "",
    discoverCat: "Technology",
    subscribed: new Set(shows.map((s) => s.id)),
    starred: new Set(["e3"]),
    bookmarks: [{ episodeId: "e1", at: 252, note: "Pale band" }],
    downloads: { e1: "completed", e6: "completed", e10: "downloading" },
    downloadBytes: { e1: 48_200_000, e6: 41_000_000, e10: 18_400_000 },
    queue: ["e4", "e5", "e7"],
    progress: {
      e1: { pos: 1420, done: false, at: Date.now() - 3600_000 },
      e3: { pos: 4280, done: true, at: Date.now() - 86400_000 },
      e6: { pos: 640, done: false, at: Date.now() - 172800_000 },
    },
    history: ["e1", "e3", "e6"],
    playingId: "e1",
    playing: false,
    position: 1420,
    speed: 1,
    sleep: null,
    media: "audio",
    panel: false,
    npOpen: false,
    miniCompact: false,
    theme: "light",
    textScale: 1,
    reduce: false,
    skipBack: 10,
    skipFwd: 30,
    rewind: true,
    hidePlayed: false,
    wifiOnly: true,
    deletePlayed: false,
    descOpen: false,
    emptyLibrary: false,
    toastTimer: 0,
    radioQuery: "",
    radioCountry: "KE",
    savedStations: new Set(["s1", "s3"]),
    liveId: null,
    interests: new Set(),
    interestsDone: false,
    draftInterests: new Set(),
    account: null,
    authMode: "login",
    updateStatus: "idle",
  };

  const $ = (id) => document.getElementById(id);
  const wide = () => window.innerWidth >= 840;
  const showById = (id) => shows.find((s) => s.id === id) || discoverExtra.find((s) => s.id === id);
  const epById = (id) => episodes.find((e) => e.id === id);
  const stationById = (id) => stations.find((s) => s.id === id);
  const countryName = (code) => countries.find((c) => c.code === code)?.name || code;
  const stationSub = (st) => [st.city, st.countryName].filter(Boolean).join(", ") + (st.bitrate ? ` · ${st.bitrate} kbps ${st.codec}` : "");
  function currentItem() {
    if (state.liveId) {
      const st = stationById(state.liveId);
      return st ? { live: true, id: st.id, title: st.name, subtitle: st.countryName, art: st.name, duration: 0 } : null;
    }
    const e = epById(state.playingId);
    if (!e) return null;
    const s = showById(e.showId);
    return { live: false, id: e.id, title: e.title, subtitle: s.title, art: s.title, duration: e.duration, episode: e };
  }
  const pal = (title) => palettes[Math.abs(hash(title)) % palettes.length];
  function hash(s) { let h = 0; for (const c of s) h = (h * 31 + c.charCodeAt(0)) | 0; return h; }
  function initials(title) { return title.split(/\s+/).slice(0, 2).map((w) => w[0]).join(""); }
  function art(title, size, radius = 14) {
    const [bg, fg] = pal(title);
    return `<div class="art" style="width:${size}px;height:${size}px;border-radius:${radius}px;background:${bg};color:${fg};font-size:${Math.round(size * 0.28)}px"><span>${initials(title)}</span></div>`;
  }
  function fmt(sec) {
    sec = Math.max(0, Math.round(sec));
    const h = Math.floor(sec / 3600);
    const m = Math.floor((sec % 3600) / 60);
    const s = sec % 60;
    return h ? `${h}:${String(m).padStart(2, "0")}:${String(s).padStart(2, "0")}` : `${m}:${String(s).padStart(2, "0")}`;
  }
  function greeting() {
    const h = new Date().getHours();
    return h < 12 ? "Good morning" : h < 18 ? "Good afternoon" : "Good evening";
  }
  function toast(msg) {
    const el = $("toast");
    el.textContent = msg;
    el.classList.add("is-on");
    clearTimeout(state.toastTimer);
    state.toastTimer = setTimeout(() => el.classList.remove("is-on"), 2200);
  }
  function go(route, extra = {}) {
    if (!["podcast", "episode", "auth", "account"].includes(route) && state.stack.length) state.stack = [];
    Object.assign(state, extra, { route });
    if (route !== "settings") state.miniCompact = false;
    render();
  }
  function openShow(id) { state.stack.push(state.route); go("podcast", { showId: id, descOpen: false }); }
  function openEpisode(id) { state.stack.push(state.route); go("episode", { episodeId: id }); }
  function back() {
    const prev = state.stack.pop() || "home";
    go(prev);
  }

  function playEpisode(id, start) {
    const e = epById(id);
    if (!e) return;
    state.liveId = null;
    if (state.playingId !== id) {
      state.playingId = id;
      const p = state.progress[id];
      state.position = start ?? (p && !p.done ? Math.max(0, p.pos - (state.rewind ? 3 : 0)) : 0);
    } else if (start != null) {
      state.position = start;
    }
    state.playing = true;
    if (!state.history.includes(id)) state.history.unshift(id);
    else state.history = [id, ...state.history.filter((x) => x !== id)];
    state.progress[id] = { pos: state.position, done: false, at: Date.now() };
    render();
  }

  function playStation(id) {
    const st = stationById(id);
    if (!st) return;
    if (state.liveId === id) {
      state.playing = !state.playing;
    } else {
      state.liveId = id;
      state.playingId = null;
      state.position = 0;
      state.playing = true;
    }
    render();
  }

  function togglePlay() {
    if (!state.playingId && !state.liveId) return;
    state.playing = !state.playing;
    renderPlayers();
    renderContinue();
  }

  function tick() {
    if (!state.playing) return;
    if (state.liveId) {
      state.position += 1;
      updateTimes();
      return;
    }
    if (!state.playingId) return;
    const e = epById(state.playingId);
    if (!e) return;
    state.position = Math.min(e.duration, state.position + state.speed);
    state.progress[e.id] = { pos: state.position, done: state.position >= e.duration - 1, at: Date.now() };
    if (state.position >= e.duration) {
      state.playing = false;
      playNext();
    }
    updateTimes();
  }

  function playNext() {
    const next = state.queue.shift();
    if (next) playEpisode(next);
    else render();
  }

  function updateTimes() {
    document.querySelectorAll("[data-pos]").forEach((el) => { el.textContent = state.liveId ? "LIVE" : fmt(state.position); });
    document.querySelectorAll("[data-left]").forEach((el) => {
      if (state.liveId) { el.textContent = ""; return; }
      const e = epById(state.playingId);
      el.textContent = e ? `-${fmt(e.duration - state.position)}` : "";
    });
    document.querySelectorAll("[data-seek]").forEach((el) => {
      if (state.liveId) { el.max = 1; el.value = 0; el.disabled = true; return; }
      el.disabled = false;
      const e = epById(state.playingId);
      if (e) { el.max = e.duration; el.value = state.position; }
    });
    document.querySelectorAll("[data-frac]").forEach((el) => {
      const e = epById(state.playingId);
      el.style.width = e && !state.liveId ? `${(state.position / e.duration) * 100}%` : "0";
    });
    document.querySelectorAll("[data-pct]").forEach((el) => {
      const e = epById(state.playingId);
      el.textContent = e && !state.liveId ? `${Math.round((state.position / e.duration) * 100)}%` : "";
    });
  }

  function applyChrome() {
    const dark = state.theme === "dark" || (state.theme === "system" && matchMedia("(prefers-color-scheme: dark)").matches);
    document.documentElement.dataset.theme = dark ? "dark" : "light";
    document.documentElement.style.setProperty("--text-scale", String(state.textScale));
    document.documentElement.dataset.reduce = state.reduce ? "1" : "0";
  }

  function navItems() {
    const mobile = [
      ["home", "Home", I.home],
      ["discover", "Discover", I.discover],
      ["radio", "Radio", I.radio],
      ["library", "Library", I.library],
      ["queue", "Queue", I.queue],
    ];
    const desk = [
      ...mobile,
      ["downloads", "Downloads", I.downloads],
      ["history", "History", I.history],
      ["settings", "Settings", I.settings],
    ];
    return wide() ? desk : mobile;
  }

  function renderNav() {
    const current = ["podcast", "episode", "auth", "account"].includes(state.route) ? (state.route === "auth" || state.route === "account" ? "settings" : "") : state.route;
    $("side-nav").innerHTML = navItems().map(([id, label, icon], i) => {
      const split = wide() && i === 5 ? '<div class="nav-split"></div>' : "";
      return `${split}<button type="button" data-go="${id}" ${current === id ? 'aria-current="page"' : ""}>${icon}<span>${label}</span></button>`;
    }).join("");
    $("tabbar").innerHTML = navItems().map(([id, label, icon]) =>
      `<button type="button" data-go="${id}" ${current === id ? 'aria-current="page"' : ""}>${icon}<span>${label}</span></button>`
    ).join("");
  }

  function pageHead(kicker, title, trailing = "") {
    return `<header class="page-head"><div>${kicker ? `<p class="kicker">${kicker}</p>` : ""}<h1>${title}</h1></div>${trailing}</header>`;
  }

  function episodeRow(e, opts = {}) {
    const s = showById(e.showId);
    const p = state.progress[e.id];
    const left = p && !p.done ? `${fmt(e.duration - p.pos)} left` : fmt(e.duration);
    return `<div class="ep-row" data-episode="${e.id}" role="button" tabindex="0">
      ${art(s.title, 54, 12)}
      <div>
        <div class="ep-title">${e.title}</div>
        <div class="ep-sub">${s.title}</div>
        <div class="ep-meta">${p && !p.done ? '<i class="dot"></i>' : ""}${e.date} · ${left}${state.downloads[e.id] === "completed" ? " · Downloaded" : ""}</div>
      </div>
      <button class="icon-btn" type="button" data-menu="${e.id}" aria-label="Episode actions">${I.more}</button>
    </div>`;
  }

  function renderHome() {
    if (state.emptyLibrary || state.subscribed.size === 0) {
      return `${pageHead(greeting(), "Listen", wide() ? "" : `<div class="row-actions"><button class="circle-btn" data-go="history" aria-label="History">${I.history}</button><button class="circle-btn" data-go="settings" aria-label="Settings">${I.settings}</button></div>`)}
        <div class="onboard">
          <div class="onboard-hero">
            <div class="onboard-mark">${I.rss}</div>
            <h2>Start your library</h2>
            <p class="muted">Everything is stored on this device. No account, no tracking.</p>
          </div>
          <button class="hairline onboard-card" data-go="discover">${I.search}<div><strong>Search for a podcast</strong><div class="muted">Browse shows by topic or host</div></div>${I.chev}</button>
          <button class="hairline onboard-card" data-sheet="opml">${I.file}<div><strong>Import from another app</strong><div class="muted">Paste an OPML file from Pocket Casts, Overcast, or AntennaPod</div></div>${I.chev}</button>
          <button class="hairline onboard-card" data-sheet="rss">${I.rss}<div><strong>Paste an RSS address</strong><div class="muted">For private or independent podcast feeds</div></div>${I.chev}</button>
          <p class="sample-note">Direct streaming from publisher RSS feeds.</p>
        </div>`;
    }
    const current = epById(state.playingId);
    const show = current && showById(current.showId);
    const filtered = episodes.filter((e) => state.subscribed.has(e.showId)).filter((e) => {
      const p = state.progress[e.id];
      if (state.homeFilter === "unplayed") return !(p && p.done);
      if (state.homeFilter === "downloaded") return state.downloads[e.id] === "completed";
      return true;
    });
    return `${pageHead(greeting(), "Listen", wide() ? "" : `<div class="row-actions"><button class="circle-btn" data-go="history" aria-label="History">${I.history}</button><button class="circle-btn" data-go="settings" aria-label="Settings">${I.settings}</button></div>`)}
      ${current ? `<div class="section"><h3>Continue</h3></div>
      <article class="hairline continue" data-open-np>
        ${art(show.title, 76, 14)}
        <div class="meta">
          <div class="show">${show.title}</div>
          <div class="title">${current.title}</div>
          <div class="progress"><div class="bar"><i data-frac></i></div><span class="pct" data-pct></span></div>
        </div>
        <button class="circle-btn filled" data-toggle-play aria-label="${state.playing ? "Pause" : "Play"}">${state.playing ? I.pause : I.play}</button>
      </article>` : ""}
      <div class="section"><h3>Your shows</h3><button class="linkish" data-go="library">See all</button></div>
      <div class="rail">${shows.filter((s) => state.subscribed.has(s.id)).map((s) => `
        <button class="rail-item" data-show="${s.id}">${art(s.title, wide() ? 140 : 114, 16)}<div class="name">${s.title}</div><div class="by">${s.author}</div></button>`).join("")}</div>
      <div class="section"><h3>New episodes</h3></div>
      <div class="pills">
        ${[["all", "All"], ["unplayed", "Unplayed"], ["downloaded", "Downloaded"]].map(([id, label]) =>
          `<button class="pill" data-home-filter="${id}" aria-pressed="${state.homeFilter === id}">${label}</button>`).join("")}
      </div>
      <div style="height:8px"></div>
      ${filtered.length ? filtered.map((e) => episodeRow(e)).join("") : `<div class="empty"><h2>Nothing here</h2><p>No episodes match this filter right now.</p></div>`}
      <p class="sample-note">Sample library for design review. Not live feeds.</p>`;
  }

  function discoverList() {
    const q = state.discoverQuery.trim().toLowerCase();
    const pool = [
      ...shows.map((s) => ({ ...s, feed: `https://feeds.example/${s.id}` })),
      ...discoverExtra,
    ];
    return pool.filter((s) => {
      if (q) return `${s.title} ${s.author} ${s.category}`.toLowerCase().includes(q);
      return s.category === state.discoverCat || (state.discoverCat === "History" && s.category === "History");
    });
  }

  function renderDiscover() {
    const list = discoverList();
    return `${pageHead("Find something new", "Discover")}
      <label class="search">${I.search}<input id="discover-q" value="${state.discoverQuery}" placeholder="Search podcasts, topics, hosts"></label>
      ${state.discoverQuery ? "" : `<div style="height:14px"></div><div class="cats">${["Technology", "Science", "News", "History", "Arts", "Business", "Society", "Food"].map((c) =>
        `<button class="pill" data-cat="${c}" aria-pressed="${state.discoverCat === c}">${c}</button>`).join("")}</div>`}
      <div style="height:12px"></div>
      ${list.length ? list.map((s) => {
        const added = state.subscribed.has(s.id);
        return `<div class="disc-row" data-show="${s.id}" role="button" tabindex="0">
          ${art(s.title, 54, 12)}
          <div><div class="show-title">${s.title}</div><div class="show-sub">${s.author} · ${s.category}</div></div>
          ${added ? `<button class="chip" type="button" data-show="${s.id}">${I.check} Added</button>` : `<button class="chip solid" type="button" data-add="${s.id}">Add</button>`}
        </div>`;
      }).join("") : `<div class="empty"><h2>No podcasts found</h2><p>Try a different search or paste the RSS feed address directly.</p><button class="btn-outline" data-sheet="rss">Add by RSS address</button></div>`}
      <div class="section"><h3>Other ways to add</h3></div>
      <div style="padding:0 var(--gutter); display:grid; gap:10px">
        <button class="hairline onboard-card" data-sheet="rss">${I.rss}<div><strong>Paste an RSS address</strong><div class="muted">For private or independent feeds</div></div>${I.chev}</button>
        <button class="hairline onboard-card" data-sheet="opml">${I.file}<div><strong>Import an OPML file</strong><div class="muted">Bring subscriptions from another app</div></div>${I.chev}</button>
      </div>`;
  }

  function radioList() {
    const q = state.radioQuery.trim().toLowerCase();
    return stations.filter((st) => {
      const countryOk = state.radioCountry === "ALL" || st.country === state.radioCountry;
      const queryOk = !q || `${st.name} ${st.city} ${st.countryName}`.toLowerCase().includes(q);
      return countryOk && queryOk;
    });
  }

  function renderRadio() {
    const list = radioList();
    const saved = stations.filter((st) => state.savedStations.has(st.id));
    const code = state.radioCountry;
    return `${pageHead("Live worldwide", "Radio", `<button class="country-pill" type="button" data-sheet="country"><span class="cc">${code}</span><span class="name">${countryName(code)}</span>${I.down}</button>`)}
      <label class="search">${I.search}<input id="radio-q" value="${state.radioQuery}" placeholder="Search stations or cities"></label>
      ${saved.length && !state.radioQuery ? `<div class="section"><h3>Saved</h3><span class="muted">${saved.length} saved</span></div>
        <div class="station-shelf">${saved.map((st) => `<button type="button" data-station="${st.id}">${art(st.name, 100, 16).replace('class="art"', `class="art${state.liveId === st.id ? " is-on" : ""}"`)}<div class="name">${st.name}</div><div class="by">${st.countryName}</div></button>`).join("")}</div>` : ""}
      <div class="section"><h3>${state.radioQuery ? "Results" : countryName(code)}</h3><span class="muted">${list.length} stations</span></div>
      ${list.length ? list.map((st) => {
        const on = state.liveId === st.id;
        const fav = state.savedStations.has(st.id);
        return `<div class="station-row${on ? " is-on" : ""}">
          ${art(st.name, 48, 12)}
          <div><div class="show-title">${st.name}${on && state.playing ? `<span class="live-tag">LIVE</span>` : ""}</div><div class="show-sub">${stationSub(st)}</div></div>
          <button class="heart-btn${fav ? " is-on" : ""}" type="button" data-fav="${st.id}" aria-label="${fav ? "Remove saved" : "Save station"}">${fav ? I.heartFill : I.heart}</button>
          <button class="circle-btn${on ? " filled" : ""}" type="button" data-station="${st.id}" aria-label="${on && state.playing ? "Pause" : "Play"}">${on && state.playing ? I.pause : I.play}</button>
        </div>`;
      }).join("") : `<div class="empty"><h2>No stations found</h2><p>Try a different station name or switch to All Countries.</p></div>`}`;
  }

  function renderAuth() {
    const mode = state.authMode;
    const title = mode === "register" ? "Create account" : mode === "reset" ? "Reset password" : "Sign in";
    return `<div class="detail-back"><button class="icon-btn" data-back aria-label="Back">${I.back}</button></div>
      ${pageHead("Optional sync", title)}
      <p class="muted" style="padding:0 var(--gutter) 12px">Sign in to keep shows, history, and bookmarks across devices. Listening still works without an account.</p>
      <div class="form-stack">
        ${mode === "register" ? `<input id="auth-name" placeholder="Display name" autocomplete="name">` : ""}
        <input id="auth-email" placeholder="Email" autocomplete="email">
        ${mode === "reset" ? "" : `<input id="auth-pass" type="password" placeholder="Password" autocomplete="${mode === "register" ? "new-password" : "current-password"}">`}
        <button class="btn" type="button" data-auth-submit>${mode === "register" ? "Create account" : mode === "reset" ? "Send reset link" : "Sign in"}</button>
        ${mode === "login" ? `<button class="btn-text" type="button" data-auth-mode="register">Create an account</button><button class="btn-text" type="button" data-auth-mode="reset">Forgot password</button>` : `<button class="btn-text" type="button" data-auth-mode="login">Back to sign in</button>`}
      </div>`;
  }

  function renderAccount() {
    const a = state.account;
    if (!a) return renderAuth();
    const initials = a.name.split(/\s+/).slice(0, 2).map((w) => w[0]).join("").toUpperCase();
    return `<div class="detail-back"><button class="icon-btn" data-back aria-label="Back">${I.back}</button></div>
      ${pageHead("", "Account")}
      <div class="settings-group hairline" style="margin:0 var(--gutter)">
        <div class="account-row"><div class="initials">${initials}</div><div><div class="show-title">${a.name}</div><div class="show-sub">${a.email}</div></div></div>
        <button class="set-row" type="button" data-sync style="width:100%;background:none;border:0;border-bottom:1px solid var(--line)"><div class="set-copy"><strong>Sync now</strong><span>${a.synced ? "Library is up to date" : "Shows, history, and bookmarks"}</span></div>${I.refresh}</button>
        <button class="set-row" type="button" data-logout style="width:100%;background:none;border:0"><div class="set-copy"><strong>Sign out</strong><span>This device keeps its local library</span></div></button>
      </div>`;
  }

  function renderLibrary() {
    const tabs = wide()
      ? [["shows", "Shows"], ["starred", "Starred"]]
      : [["shows", "Shows"], ["starred", "Starred"], ["downloads", "Downloads"]];
    const q = state.libQuery.trim().toLowerCase();
    let body = "";
    if (state.libTab === "downloads" && !wide()) body = downloadsBody();
    else if (state.libTab === "starred") body = starredBody();
    else {
      const list = shows.filter((s) => state.subscribed.has(s.id))
        .filter((s) => !q || `${s.title} ${s.author}`.toLowerCase().includes(q) || episodes.some((e) => e.showId === s.id && e.title.toLowerCase().includes(q)))
        .sort((a, b) => state.libSort === "az" ? a.title.localeCompare(b.title) : b.updated - a.updated);
      body = `<label class="search">${I.search}<input id="lib-q" value="${state.libQuery}" placeholder="Search shows and episodes"></label>
        ${!q && list.length ? `<div class="lib-tools">
          <button class="btn-text" data-sort>${state.libSort === "az" ? "A to Z" : "Recently updated"}</button>
          <div class="seg">
            <button data-view="grid" aria-pressed="${state.libView === "grid"}" aria-label="Grid">${I.grid}</button>
            <button data-view="list" aria-pressed="${state.libView === "list"}" aria-label="List">${I.list}</button>
          </div>
        </div>` : ""}
        ${!list.length ? `<div class="empty"><h2>Your library is empty</h2><p>Search for a podcast, paste an RSS address, or import an OPML file.</p><button class="btn" data-sheet="add">Add a podcast</button></div>`
          : state.libView === "list" || q
            ? list.map((s) => `<button class="show-row" data-show="${s.id}">${art(s.title, 54, 12)}<div><div class="show-title">${s.title}</div><div class="show-sub">${s.author}</div></div>${I.chev}</button>`).join("")
            : `<div class="grid">${list.map((s) => `<button data-show="${s.id}">${art(s.title, 140, 16)}<div class="name">${s.title}</div><div class="by">${s.author}</div></button>`).join("")}</div>`}`;
    }
    return `${pageHead(`${state.subscribed.size} subscription${state.subscribed.size === 1 ? "" : "s"}`, "Library", `<button class="circle-btn filled" data-sheet="add" aria-label="Add podcast">${I.plus}</button>`)}
      <div class="pills" style="padding-bottom:14px">${tabs.map(([id, label]) => `<button class="pill" data-lib-tab="${id}" aria-pressed="${state.libTab === id}">${label}</button>`).join("")}</div>
      ${body}`;
  }

  function starredBody() {
    const starred = episodes.filter((e) => state.starred.has(e.id));
    if (!starred.length && !state.bookmarks.length) {
      return `<div class="empty"><h2>No starred episodes or bookmarks</h2><p>Star favorite episodes or drop timestamped bookmarks while listening.</p></div>`;
    }
    return `${starred.length ? `<div class="section"><h3>Starred episodes</h3></div>${starred.map((e) => episodeRow(e)).join("")}` : ""}
      ${state.bookmarks.length ? `<div class="section"><h3>Bookmarks</h3></div>${state.bookmarks.map((b) => {
        const e = epById(b.episodeId);
        return `<button class="hist-row" data-episode="${e.id}">${art(showById(e.showId).title, 48, 12)}<div><div class="ep-title">${e.title}</div><div class="ep-sub">${fmt(b.at)} · ${b.note}</div></div></button>`;
      }).join("")}` : ""}`;
  }

  function downloadsBody() {
    const ids = Object.keys(state.downloads);
    const done = ids.filter((id) => state.downloads[id] === "completed");
    const bytes = done.reduce((n, id) => n + (state.downloadBytes[id] || 0), 0);
    return `<div style="padding:8px var(--gutter)"><div class="hairline" style="padding:18px;display:flex;justify-content:space-between;gap:12px;align-items:center">
        <div><div class="serif" style="font-size:26px">${(bytes / 1e6).toFixed(0)} MB</div><div class="muted">${done.length} episode${done.length === 1 ? "" : "s"} on this device</div></div>
        <button class="btn-outline" data-clear-played>Delete played</button>
      </div></div>
      ${ids.length ? ids.map((id) => {
        const e = epById(id);
        const st = state.downloads[id];
        return `<button class="dl-row" data-episode="${id}">${art(showById(e.showId).title, 48, 12)}<div><div class="ep-title">${e.title}</div><div class="ep-sub">${st === "downloading" ? "Downloading 38%" : "Downloaded"}</div></div><span class="muted">${st === "completed" ? I.check : ""}</span></button>`;
      }).join("") : `<div class="empty"><h2>No downloads</h2><p>Save episodes for listening without a connection.</p></div>`}`;
  }

  function renderDownloads() {
    return `${pageHead("On this device", "Downloads")}${downloadsBody()}`;
  }

  function renderQueue() {
    const current = currentItem();
    return `${pageHead(`${state.queue.length} up next`, "Queue", state.queue.length ? `<button class="btn-outline" data-clear-queue>Clear</button>` : "")}
      ${current ? `<div class="now-playing-card">${art(current.art, 52, 12)}<div><div class="kicker" style="color:var(--accent);letter-spacing:.1em;font-weight:700">${current.live ? "LIVE RADIO" : state.playing ? "PLAYING NOW" : "PAUSED"}</div><div class="ep-title">${current.title}</div></div><div class="eq"><i></i><i></i><i></i></div></div>` : ""}
      <div class="section"><h3>Up next</h3>${state.queue.length > 1 ? `<span class="muted">Drag to reorder</span>` : ""}</div>
      ${state.queue.length ? state.queue.map((id, i) => {
        const e = epById(id);
        return `<div class="q-row"><span class="muted">${I.drag}</span>${art(showById(e.showId).title, 48, 12)}<button class="ep-title" data-episode="${id}" style="background:none;border:0;text-align:left;padding:0">${e.title}<div class="ep-sub">${showById(e.showId).title}</div></button><button class="icon-btn" data-unqueue="${i}" aria-label="Remove">${I.close}</button></div>`;
      }).join("") : `<div class="empty"><h2>Nothing queued</h2><p>Use an episode menu to line it up after this one.</p></div>`}`;
  }

  function renderHistory() {
    const items = state.history.map(epById).filter(Boolean);
    return `${!wide() ? `<div class="detail-back"><button class="icon-btn" data-back aria-label="Back">${I.back}</button></div>` : ""}
      ${pageHead("", "History")}
      ${items.length ? items.map((e) => {
        const p = state.progress[e.id];
        return `<button class="hist-row" data-episode="${e.id}">${art(showById(e.showId).title, 48, 12)}<div><div class="ep-title">${e.title}</div><div class="ep-sub">${showById(e.showId).title} · ${p?.done ? "Played" : `${fmt((p?.pos || 0))} in`}</div></div></button>`;
      }).join("") + `<p class="sample-note">History stays on this device.</p>`
        : `<div class="empty"><h2>Nothing played yet</h2><p>Episodes you listen to will appear here. This list never leaves your device.</p></div>`}`;
  }

  function renderSettings() {
    const sw = (key, on) => `<button class="switch" role="switch" aria-checked="${on}" data-switch="${key}"><i></i></button>`;
    const seg = (key, options, value) => `<div class="seg">${options.map(([v, l]) => `<button data-pref="${key}" data-val="${v}" aria-pressed="${String(value) === String(v)}">${l}</button>`).join("")}</div>`;
    const account = state.account;
    const updateLabel = state.updateStatus === "checking" ? "Checking for updates…" : state.updateStatus === "current" ? "1.0.0 · Up to date" : "Version 1.0.0";
    return `${!wide() ? `<div class="detail-back"><button class="icon-btn" data-back aria-label="Back">${I.back}</button></div>` : ""}
      ${pageHead("", "Settings")}
      <div class="settings-label">ACCOUNT</div>
      <div class="settings-group hairline">
        ${account
          ? `<button class="account-row" type="button" data-go="account"><div class="initials">${account.name.split(/\s+/).slice(0, 2).map((w) => w[0]).join("").toUpperCase()}</div><div><div class="show-title">${account.name}</div><div class="show-sub">${account.synced ? account.email : "Sync shows, history & bookmarks"}</div></div><span class="btn-outline">Manage</span></button>`
          : `<button class="account-row" type="button" data-go="auth"><div class="initials">${I.person}</div><div><div class="show-title">Sign in to sync</div><div class="show-sub">Sync shows, history & bookmarks across devices</div></div><span class="btn-outline">Sign in</span></button>`}
      </div>
      <div class="settings-label">PLAYBACK</div>
      <div class="settings-group hairline">
        <div class="set-row"><div class="set-copy"><strong>Skip back</strong></div>${seg("skipBack", [[10, "10s"], [15, "15s"], [30, "30s"]], state.skipBack)}</div>
        <div class="set-row"><div class="set-copy"><strong>Skip forward</strong></div>${seg("skipFwd", [[15, "15s"], [30, "30s"], [45, "45s"]], state.skipFwd)}</div>
        <button class="set-row" data-sheet="speed" style="width:100%;background:none;border:0;border-bottom:1px solid var(--line)"><div class="set-copy"><strong>Default speed</strong></div><span style="color:var(--accent);font-weight:700">${state.speed}×</span></button>
        <div class="set-row"><div class="set-copy"><strong>Rewind slightly on resume</strong><span>3 seconds, so you never lose your place</span></div>${sw("rewind", state.rewind)}</div>
        <div class="set-row"><div class="set-copy"><strong>Hide played episodes</strong><span>In every podcast episode list</span></div>${sw("hidePlayed", state.hidePlayed)}</div>
      </div>
      <div class="settings-label">DOWNLOADS</div>
      <div class="settings-group hairline">
        <div class="set-row"><div class="set-copy"><strong>Download on Wi-Fi only</strong></div>${sw("wifiOnly", state.wifiOnly)}</div>
        <div class="set-row"><div class="set-copy"><strong>Delete after playing</strong></div>${sw("deletePlayed", state.deletePlayed)}</div>
      </div>
      <div class="settings-label">LIBRARY & FEEDS</div>
      <div class="settings-group hairline">
        <button class="set-row" data-refresh style="width:100%;background:none;border:0;border-bottom:1px solid var(--line)"><div class="set-copy"><strong>Refresh all feeds</strong></div>${I.refresh}</button>
        <button class="set-row" data-sheet="opml" style="width:100%;background:none;border:0;border-bottom:1px solid var(--line)"><div class="set-copy"><strong>Import subscriptions (OPML)</strong></div>${I.file}</button>
        <button class="set-row" data-export style="width:100%;background:none;border:0"><div class="set-copy"><strong>Export subscriptions (OPML)</strong><span>Copies OPML XML to clipboard</span></div>${I.downloads}</button>
      </div>
      <div class="settings-label">APPEARANCE & ACCESSIBILITY</div>
      <div class="settings-group hairline">
        <div class="set-row"><div class="set-copy"><strong>Theme</strong></div>${seg("theme", [["system", "Auto"], ["light", "Light"], ["dark", "Dark"]], state.theme)}</div>
        <div class="set-row"><div class="set-copy"><strong>Text size</strong></div>${seg("textScale", [[0.92, "Small"], [1, "Default"], [1.14, "Large"]], state.textScale)}</div>
        <div class="set-row"><div class="set-copy"><strong>Reduce motion</strong></div>${sw("reduce", state.reduce)}</div>
        <div class="set-row"><div class="set-copy"><strong>Preview empty library</strong><span>Shows first-run Home</span></div>${sw("emptyLibrary", state.emptyLibrary)}</div>
        <button class="set-row" type="button" data-edit-interests style="width:100%;background:none;border:0"><div class="set-copy"><strong>Interests</strong><span>${state.interests.size ? [...state.interests].join(", ") : "Pick topics for Discover"}</span></div>${I.chev}</button>
      </div>
      ${wide() ? `<div class="settings-label">KEYBOARD SHORTCUTS</div>
      <div class="settings-group hairline">
        <div class="set-row"><div class="set-copy"><strong>Play / pause</strong></div><span class="muted">Space</span></div>
        <div class="set-row"><div class="set-copy"><strong>Seek back / forward</strong></div><span class="muted">← / →</span></div>
        <div class="set-row"><div class="set-copy"><strong>Search Discover</strong></div><span class="muted">Ctrl + K</span></div>
        <div class="set-row"><div class="set-copy"><strong>Close panel</strong></div><span class="muted">Esc</span></div>
      </div>` : ""}
      <div class="settings-label">UPDATES</div>
      <div class="settings-group hairline">
        <button class="set-row" type="button" data-check-update style="width:100%;background:none;border:0"><div class="set-copy"><strong>App updates</strong><span>${updateLabel}</span></div>${I.refresh}</button>
      </div>
      <div class="settings-label">ABOUT</div>
      <div class="settings-group hairline">
        <div class="set-row"><div class="set-copy"><strong>Version</strong></div><span class="muted">1.0.0 mockup</span></div>
        <div class="set-row"><div class="set-copy"><strong>Your data</strong><span>${state.account ? "Local-first. Cloud sync is optional." : "Stored locally on this device. Sign-in is optional."}</span></div></div>
      </div>
      <p class="sample-note">Sample data for design review.</p>`;
  }

  function renderPodcast() {
    const s = showById(state.showId);
    if (!s) return `<div class="empty"><h2>Podcast not found</h2></div>`;
    let list = episodes.filter((e) => e.showId === s.id);
    if (state.hidePlayed) list = list.filter((e) => !(state.progress[e.id] && state.progress[e.id].done));
    const subscribed = state.subscribed.has(s.id);
    return `<div class="detail-back"><button class="icon-btn" data-back aria-label="Back">${I.back}</button>
        <span style="flex:1"></span>
        <button class="icon-btn" data-sheet="show-settings" aria-label="Show settings">${I.settings}</button>
        <button class="icon-btn" data-refresh aria-label="Refresh feed">${I.refresh}</button>
      </div>
      <div class="show-hero">
        ${art(s.title, wide() ? 180 : 168, 20)}
        <div class="copy">
          <h1>${s.title}</h1>
          <p class="muted">${s.author}${s.category ? " · " + s.category : ""}</p>
          <div class="actions" style="padding-left:0; justify-content:${wide() ? "flex-start" : "center"}">
            <button class="btn" data-play-latest="${s.id}">Play latest</button>
            <button class="btn-outline" data-sub="${s.id}">${subscribed ? "Subscribed" : "Subscribe"}</button>
          </div>
        </div>
      </div>
      <p class="desc ${state.descOpen ? "" : "clamp"}" style="padding:18px var(--gutter) 0; text-align:${wide() ? "left" : "center"}; margin-inline:${wide() ? "0" : "auto"}">${s.desc || "Independent show added from a sample feed."}</p>
      <div style="text-align:${wide() ? "left" : "center"}; padding:0 var(--gutter)"><button class="btn-text" data-desc>${state.descOpen ? "Show less" : "More"}</button></div>
      <div class="section"><h3>Episodes</h3></div>
      ${list.map((e) => episodeRow(e)).join("") || `<div class="empty"><p>No episodes in this sample feed.</p></div>`}`;
  }

  function renderEpisode() {
    const e = epById(state.episodeId);
    if (!e) return `<div class="empty"><h2>Episode not found</h2><p>This episode is no longer in your local library.</p></div>`;
    const s = showById(e.showId);
    const p = state.progress[e.id];
    const playingThis = state.playingId === e.id && state.playing;
    const dl = state.downloads[e.id];
    const chapters = chapterMap[e.id] || [];
    return `<div class="detail-back"><button class="icon-btn" data-back aria-label="Back">${I.back}</button><span style="flex:1"></span><button class="icon-btn" data-menu="${e.id}" aria-label="More actions">${I.more}</button></div>
      <div class="ep-hero">${art(s.title, wide() ? 104 : 74, 16)}
        <div><button class="linkish" data-show="${s.id}">${s.title}</button><div class="muted">${e.date} · ${fmt(e.duration)}${chapters.length ? ` · ${chapters.length} chapters` : ""}</div></div>
      </div>
      <div style="padding:18px var(--gutter) 0"><h1 style="font-size:26px">${e.title}</h1></div>
      <div class="actions">
        <button class="btn" data-play="${e.id}">${playingThis ? "Pause" : p && !p.done && p.pos ? `Resume · ${fmt(e.duration - p.pos)} left` : "Play"}</button>
        <button class="btn-outline" data-dl="${e.id}">${dl === "completed" ? "Downloaded" : dl === "downloading" ? "Downloading 38%" : "Download"}</button>
        ${e.transcript ? `<button class="btn-outline" data-sheet="transcript">Transcript</button>` : ""}
      </div>
      ${chapters.length ? `<div class="section"><h3>Chapters</h3></div>${chapters.map(([t, title]) => `<button class="chapter" data-play="${e.id}" data-start="${toSec(t)}"><time>${t}</time><span>${title}</span></button>`).join("")}` : ""}
      <div class="section"><h3>Show notes</h3></div>
      <div class="notes"><p>${e.notes.replace(/(\d{2}:\d{2})/g, '<button data-play="' + e.id + '" data-start="$1">$1</button>')}</p></div>`;
  }

  function toSec(stamp) {
    if (typeof stamp === "number") return stamp;
    if (String(stamp).includes(":")) {
      const p = String(stamp).split(":").map(Number);
      return p.length === 3 ? p[0] * 3600 + p[1] * 60 + p[2] : p[0] * 60 + p[1];
    }
    return 0;
  }

  function nowPlayingInner(panel) {
    const item = currentItem();
    if (!item) return `<div class="empty"><h2>Nothing playing</h2><p>Pick an episode from your library, Discover, or Radio.</p></div>`;
    if (item.live) {
      return `<div class="np-top">
        <button class="icon-btn" data-close-np aria-label="Close">${panel ? I.close : I.down}</button>
        <div class="kicker" style="letter-spacing:.1em;font-weight:700">LIVE RADIO</div>
        <button class="heart-btn${state.savedStations.has(item.id) ? " is-on" : ""}" data-fav="${item.id}" aria-label="Save station">${state.savedStations.has(item.id) ? I.heartFill : I.heart}</button>
      </div>
      <div class="np-body">
        <div class="np-art">${art(item.art, panel ? 230 : 280, 22)}</div>
        <h2>${item.title}</h2>
        <p class="muted">${item.subtitle}</p>
        <p class="kicker" style="margin-top:16px;color:var(--accent);letter-spacing:.12em;font-weight:700">LIVE</p>
        <div class="transport">
          <button class="play-xl" data-toggle-play aria-label="${state.playing ? "Pause" : "Play"}">${state.playing ? I.pause : I.play}</button>
        </div>
      </div>`;
    }
    const e = item.episode;
    const s = showById(e.showId);
    const chapters = chapterMap[e.id] || [];
    return `<div class="np-top">
        <button class="icon-btn" data-close-np aria-label="Close">${panel ? I.close : I.down}</button>
        <div style="text-align:center">${e.video ? `<div class="seg"><button data-media="audio" aria-pressed="${state.media === "audio"}">Audio</button><button data-media="video" aria-pressed="${state.media === "video"}">Video</button></div>` : `<div class="kicker" style="letter-spacing:.1em;font-weight:700">NOW PLAYING</div>`}</div>
        <button class="icon-btn" data-star="${e.id}" aria-label="Star">${state.starred.has(e.id) ? I.starFill : I.star}</button>
      </div>
      <div class="np-body">
        <div class="np-art">${state.media === "video" && e.video
          ? `<div class="art" style="width:100%;max-width:${panel ? 320 : 340}px;height:${panel ? 180 : 200}px;border-radius:18px;background:#1a1815;color:#f1ede5">Video preview</div>`
          : art(s.title, panel ? 230 : 280, 22)}</div>
        <h2>${e.title}</h2>
        <p class="muted">${s.title}</p>
        <div class="seek" style="margin-top:16px"><span data-pos>${fmt(state.position)}</span><input data-seek type="range" min="0" max="${e.duration}" value="${state.position}"><span data-left>-${fmt(e.duration - state.position)}</span></div>
        <div class="transport">
          <button class="icon-btn" data-prev aria-label="Previous">${I.prev}</button>
          <button class="icon-btn" data-skip="-1" aria-label="Skip back">${I.skipBack}</button>
          <button class="play-xl" data-toggle-play aria-label="${state.playing ? "Pause" : "Play"}">${state.playing ? I.pause : I.play}</button>
          <button class="icon-btn" data-skip="1" aria-label="Skip forward">${I.skipFwd}</button>
          <button class="icon-btn" data-next aria-label="Next">${I.next}</button>
        </div>
        <div class="np-tools">
          <button class="btn-text" data-sheet="speed">${state.speed}×</button>
          <button class="btn-text" data-sheet="sleep">${I.moon}${state.sleep ? " On" : ""}</button>
          <button class="btn-outline" data-sheet="bookmark">Bookmark</button>
          ${e.transcript ? `<button class="btn-outline" data-sheet="transcript">Transcript</button>` : ""}
        </div>
        ${chapters.length ? `<div class="section" style="padding-left:0;padding-right:0"><h3>Chapters</h3></div>${chapters.map(([t, title]) => `<button class="chapter" style="padding-left:0;padding-right:0" data-play="${e.id}" data-start="${toSec(t)}"><time>${t}</time><span>${title}</span></button>`).join("")}` : ""}
      </div>`;
  }

  function renderPlayers() {
    const item = currentItem();
    const e = item?.episode;
    $("desktop-player").innerHTML = `<button class="ep-row" data-toggle-panel style="border:0;padding:0;grid-template-columns:54px minmax(0,1fr)">${item ? art(item.art, 54, 10) : art("Podcasts", 54, 10)}<div><div class="ep-title">${item ? item.title : "Not playing"}</div><div class="ep-sub">${item ? (item.live ? "Live radio" : item.subtitle) : "Select an episode to start"}</div></div></button>
      <div>
        <div class="transport" style="margin:0 0 4px">
          <button class="icon-btn" data-skip="-1" ${item?.live ? "disabled" : ""}>${I.skipBack}</button>
          <button class="circle-btn filled" data-toggle-play>${state.playing ? I.pause : I.play}</button>
          <button class="icon-btn" data-skip="1" ${item?.live ? "disabled" : ""}>${I.skipFwd}</button>
          <button class="icon-btn" data-next ${item?.live ? "disabled" : ""}>${I.next}</button>
        </div>
        <div class="seek"><span data-pos>${item?.live ? "LIVE" : fmt(state.position)}</span><input data-seek type="range" min="0" max="${e ? e.duration : 1}" value="${item?.live ? 0 : state.position}" ${item?.live ? "disabled" : ""}><span data-left>${e ? `-${fmt(e.duration - state.position)}` : ""}</span></div>
      </div>
      <div class="row-actions" style="justify-content:flex-end">
        <button class="btn-outline" data-sheet="speed">${state.speed}×</button>
        <button class="icon-btn" data-sheet="sleep" aria-label="Sleep timer">${I.moon}</button>
        <button class="icon-btn" data-toggle-panel aria-label="Now Playing panel">${I.split}</button>
      </div>`;

    const hideMini = state.route === "settings" || state.route === "auth" || state.route === "account" || state.npOpen || !item;
    $("mini").className = `mini${hideMini ? "" : " is-on"}${state.miniCompact ? " compact" : ""}`;
    $("mini").innerHTML = item ? `${art(item.art, state.miniCompact ? 40 : 44, 10)}
      <div class="mini-copy"><div class="ep-title">${item.title}</div><div class="ep-sub">${item.live ? "Live radio" : item.subtitle}</div></div>
      <button class="circle-btn filled" data-toggle-play>${state.playing ? I.pause : I.play}</button>
      <button class="icon-btn mini-close" data-stop aria-label="Dismiss player">${I.close}</button>` : "";

    $("np-panel").classList.toggle("is-on", wide() && state.panel);
    $("np-panel").innerHTML = wide() && state.panel ? nowPlayingInner(true) : "";
    $("np-mobile").classList.toggle("is-on", !wide() && state.npOpen);
    $("np-mobile").innerHTML = !wide() && state.npOpen ? nowPlayingInner(false) : "";
  }

  function renderOnboard() {
    const box = $("onboard");
    if (state.interestsDone) { box.hidden = true; box.innerHTML = ""; return; }
    box.hidden = false;
    box.innerHTML = `<div class="onboard-inner">
      <div class="onboard-brand">${I.radio}<span>Podcasts</span></div>
      <h1>What do you like to listen to?</h1>
      <p class="muted" style="margin-top:8px">Pick a few topics so Discover can curate recommendations around your tastes.</p>
      <div class="hairline" style="margin-top:22px"><div class="topic-wrap">${topics.map((t) => `<button class="topic-chip" type="button" data-topic="${t}" aria-pressed="${state.draftInterests.has(t)}">${t}</button>`).join("")}</div></div>
      <div style="display:flex;justify-content:space-between;align-items:center;margin-top:22px">
        <button class="btn-text" type="button" data-skip-interests>Skip for now</button>
        <button class="btn" type="button" data-save-interests>${state.draftInterests.size ? `Continue (${state.draftInterests.size})` : "Continue"}</button>
      </div>
    </div>`;
  }

  function renderContinue() {
    const btn = document.querySelector("[data-toggle-play]");
    if (state.route === "home") render();
    else renderPlayers();
  }

  function renderMain() {
    const map = {
      home: renderHome,
      discover: renderDiscover,
      radio: renderRadio,
      library: renderLibrary,
      queue: renderQueue,
      downloads: renderDownloads,
      history: renderHistory,
      settings: renderSettings,
      podcast: renderPodcast,
      episode: renderEpisode,
      auth: renderAuth,
      account: renderAccount,
    };
    $("main").innerHTML = `<section class="page is-on">${(map[state.route] || renderHome)()}</section>`;
    updateTimes();
  }

  function render() {
    applyChrome();
    renderNav();
    renderMain();
    renderPlayers();
    renderOnboard();
  }

  function openSheet(kind) {
    const sheet = $("sheet");
    const close = `<div class="scrim" data-close-sheet></div>`;
    let body = "";
    if (kind === "add") {
      body = `<button class="menu-item" data-go="discover" data-close-sheet>${I.search} Search for a podcast</button>
        <button class="menu-item" data-sheet="rss">${I.rss} Add by RSS address</button>
        <button class="menu-item" data-sheet="opml">${I.file} Import OPML file</button>`;
    } else if (kind === "rss") {
      body = `<h2>Add by RSS address</h2><p class="muted">Paste a feed URL. Sample mockup accepts any http(s) address.</p>
        <label class="search" style="margin:14px 0"><input id="rss-url" placeholder="https://"></label>
        <div class="row-actions"><button class="btn-outline" data-paste>Paste</button><button class="btn" data-add-rss>Add podcast</button></div>`;
    } else if (kind === "opml") {
      body = `<h2>Import OPML</h2><p class="muted">Paste OPML from Pocket Casts, Overcast, or AntennaPod.</p>
        <textarea id="opml" rows="7" style="width:100%;margin:14px 0;border:1px solid var(--line);border-radius:14px;padding:12px;background:var(--bg)"></textarea>
        <button class="btn" data-import-opml>Import</button>`;
    } else if (kind === "speed") {
      body = `<div style="display:flex;justify-content:space-between"><h2>Playback speed</h2><strong style="color:var(--accent)">${state.speed}×</strong></div>
        <input data-speed type="range" min="0.5" max="3" step="0.05" value="${state.speed}" style="width:100%;margin:16px 0;accent-color:var(--accent)">
        <div class="pills" style="padding:0">${[0.5, 0.75, 1, 1.25, 1.5, 1.75, 2, 2.5, 3].map((n) => `<button class="pill" data-set-speed="${n}" aria-pressed="${state.speed === n}">${n}×</button>`).join("")}</div>`;
    } else if (kind === "sleep") {
      body = `<h2>Sleep timer</h2><div class="pills" style="padding:12px 0">${[5, 15, 30, 45, 60].map((n) => `<button class="pill" data-sleep="${n}">${n} min</button>`).join("")}
        <button class="pill" data-sleep="episode">End of episode</button><button class="pill" data-sleep="chapter">End of chapter</button><button class="pill" data-sleep="off">Off</button></div>`;
    } else if (kind === "transcript") {
      body = `<h2>Transcript</h2><label class="search" style="margin:12px 0">${I.search}<input id="tr-q" placeholder="Search transcript"></label>
        ${transcriptLines.map(([t, line]) => `<button class="chapter" data-play="${state.playingId}" data-start="${t}"><time>${fmt(t)}</time><span>${line}</span></button>`).join("")}`;
    } else if (kind === "bookmark") {
      body = `<h2>Add bookmark</h2><p class="muted">At ${fmt(state.position)}</p>
        <label class="search" style="margin:14px 0"><input id="bm-note" placeholder="Optional note"></label>
        <button class="btn" data-save-bm>Save bookmark</button>`;
    } else if (kind === "show-settings") {
      body = `<h2>Show settings</h2><p class="muted">Speed, skip intro, and skip outro for this show only.</p>
        <div class="set-row"><div class="set-copy"><strong>Custom speed</strong></div><span>1.25×</span></div>
        <div class="set-row"><div class="set-copy"><strong>Skip intro</strong></div><span>15s</span></div>
        <div class="set-row"><div class="set-copy"><strong>Skip outro</strong></div><span>10s</span></div>
        <button class="btn" data-close-sheet>Save</button>`;
    } else if (kind === "country") {
      body = `<h2>Country</h2><div class="pills" style="padding:12px 0 0;flex-wrap:wrap">${countries.map((c) => `<button class="pill" data-country="${c.code}" aria-pressed="${state.radioCountry === c.code}">${c.name}</button>`).join("")}</div>`;
    } else if (kind.startsWith("menu:")) {
      const e = epById(kind.slice(5));
      body = `<p class="muted">${e.title}</p>
        <button class="menu-item" data-play="${e.id}" data-close-sheet>${I.play} Play now</button>
        <button class="menu-item" data-queue-next="${e.id}">Play next</button>
        <button class="menu-item" data-queue-last="${e.id}">Add to queue</button>
        <button class="menu-item" data-dl="${e.id}">Download</button>
        <button class="menu-item" data-star="${e.id}">${state.starred.has(e.id) ? "Remove star" : "Star episode"}</button>
        <button class="menu-item" data-played="${e.id}">Mark played</button>
        <button class="menu-item" data-show="${e.showId}" data-close-sheet>Go to show</button>`;
    }
    sheet.innerHTML = `${close}<div class="${wide() && (kind === "rss" || kind === "opml") ? "dialog" : "sheet-panel"}"><div class="handle"></div>${body}</div>`;
    sheet.classList.add("is-on");
  }

  function closeSheet() { $("sheet").classList.remove("is-on"); $("sheet").innerHTML = ""; }

  document.addEventListener("click", (ev) => {
    const t = ev.target.closest("button, [data-go], [data-show], [data-episode], [data-menu], [data-open-np], [data-play], .disc-row, #mini");
    if (!t) return;
    if (t.dataset.closeSheet != null || ev.target.dataset.closeSheet != null) { closeSheet(); return; }
    if (t.dataset.topic) { state.draftInterests.has(t.dataset.topic) ? state.draftInterests.delete(t.dataset.topic) : state.draftInterests.add(t.dataset.topic); renderOnboard(); return; }
    if (t.dataset.skipInterests != null) { state.interestsDone = true; renderOnboard(); return; }
    if (t.dataset.saveInterests != null) { state.interests = new Set(state.draftInterests); state.interestsDone = true; render(); toast(state.interests.size ? `Discover set for ${state.interests.size} topics` : "Interests cleared"); return; }
    if (t.dataset.menu) { ev.stopPropagation(); openSheet("menu:" + t.dataset.menu); return; }
    if (t.dataset.go) { closeSheet(); if (["auth", "account"].includes(t.dataset.go)) state.stack.push(state.route); go(t.dataset.go); return; }
    if (t.dataset.station) { playStation(t.dataset.station); return; }
    if (t.dataset.fav) { ev.stopPropagation(); state.savedStations.has(t.dataset.fav) ? state.savedStations.delete(t.dataset.fav) : state.savedStations.add(t.dataset.fav); toast(state.savedStations.has(t.dataset.fav) ? "Station saved" : "Removed from saved"); render(); return; }
    if (t.dataset.country) { state.radioCountry = t.dataset.country; closeSheet(); render(); return; }
    if (t.dataset.authMode) { state.authMode = t.dataset.authMode; render(); return; }
    if (t.dataset.authSubmit != null) {
      if (state.authMode === "reset") { toast("Reset link sent"); state.authMode = "login"; render(); return; }
      const email = $("auth-email")?.value.trim() || "listener@example.com";
      const name = $("auth-name")?.value.trim() || email.split("@")[0];
      state.account = { name, email, synced: false };
      toast("Signed in");
      go("account");
      return;
    }
    if (t.dataset.sync != null) { if (state.account) state.account.synced = true; toast("Library synced"); render(); return; }
    if (t.dataset.logout != null) { state.account = null; toast("Signed out"); go("settings"); return; }
    if (t.dataset.editInterests != null) { state.draftInterests = new Set(state.interests); state.interestsDone = false; renderOnboard(); return; }
    if (t.dataset.checkUpdate != null) { state.updateStatus = "checking"; render(); setTimeout(() => { state.updateStatus = "current"; render(); toast("You’re up to date"); }, 700); return; }
    if (t.dataset.show) { closeSheet(); openShow(t.dataset.show); return; }
    if (t.dataset.episode && !t.dataset.play) { openEpisode(t.dataset.episode); return; }
    if (t.dataset.openNp != null && !ev.target.closest("[data-toggle-play]")) { if (wide()) { state.panel = true; renderPlayers(); } else { state.npOpen = true; renderPlayers(); } return; }
    if (t.id === "mini" && !ev.target.closest("button")) {
      if (state.miniCompact) { state.miniCompact = false; renderPlayers(); }
      else { state.npOpen = true; renderPlayers(); }
      return;
    }
    if (t.dataset.togglePlay != null) { ev.stopPropagation(); togglePlay(); return; }
    if (t.dataset.homeFilter) { state.homeFilter = t.dataset.homeFilter; render(); return; }
    if (t.dataset.cat) { state.discoverCat = t.dataset.cat; render(); return; }
    if (t.dataset.libTab) { state.libTab = t.dataset.libTab; render(); return; }
    if (t.dataset.view) { state.libView = t.dataset.view; render(); return; }
    if (t.dataset.sort != null) { state.libSort = state.libSort === "az" ? "recent" : "az"; render(); return; }
    if (t.dataset.sheet) { openSheet(t.dataset.sheet); return; }
    if (t.dataset.add) {
      state.subscribed.add(t.dataset.add);
      if (!shows.find((s) => s.id === t.dataset.add)) {
        const extra = discoverExtra.find((s) => s.id === t.dataset.add);
        shows.push({ ...extra, desc: "Added from Discover for this mockup.", updated: 0 });
        episodes.push(ep("x" + extra.id, extra.id, "Pilot: a first hour", "10 Dec", 2400, false, false, false));
      }
      toast("Subscribed");
      render();
      return;
    }
    if (t.dataset.play) {
      const start = t.dataset.start != null ? toSec(t.dataset.start) : undefined;
      if (state.playingId === t.dataset.play && start == null) togglePlay();
      else playEpisode(t.dataset.play, start);
      return;
    }
    if (t.dataset.playLatest) {
      const latest = episodes.find((e) => e.showId === t.dataset.playLatest);
      if (latest) playEpisode(latest.id);
      return;
    }
    if (t.dataset.sub) {
      if (state.subscribed.has(t.dataset.sub)) state.subscribed.delete(t.dataset.sub);
      else state.subscribed.add(t.dataset.sub);
      render();
      return;
    }
    if (t.dataset.back != null) { back(); return; }
    if (t.dataset.desc != null) { state.descOpen = !state.descOpen; render(); return; }
    if (t.dataset.refresh != null) { toast("All feeds up to date"); return; }
    if (t.dataset.export != null) { toast("OPML copied to clipboard"); return; }
    if (t.dataset.clearQueue != null) { state.queue = []; render(); return; }
    if (t.dataset.unqueue != null) { state.queue.splice(+t.dataset.unqueue, 1); render(); return; }
    if (t.dataset.queueNext) { state.queue.unshift(t.dataset.queueNext); closeSheet(); toast("Will play next"); return; }
    if (t.dataset.queueLast) { state.queue.push(t.dataset.queueLast); closeSheet(); toast("Added to queue"); return; }
    if (t.dataset.star) { state.starred.has(t.dataset.star) ? state.starred.delete(t.dataset.star) : state.starred.add(t.dataset.star); closeSheet(); render(); return; }
    if (t.dataset.dl) {
      const id = t.dataset.dl;
      state.downloads[id] = state.downloads[id] === "completed" ? undefined : "completed";
      if (!state.downloads[id]) delete state.downloads[id];
      else state.downloadBytes[id] = 36_000_000;
      closeSheet(); toast(state.downloads[id] ? "Downloaded" : "Download removed"); render(); return;
    }
    if (t.dataset.played) { state.progress[t.dataset.played] = { pos: epById(t.dataset.played).duration, done: true, at: Date.now() }; closeSheet(); render(); return; }
    if (t.dataset.clearPlayed != null) { toast("No played downloads to delete"); return; }
    if (t.dataset.switch) { state[t.dataset.switch] = !state[t.dataset.switch]; render(); return; }
    if (t.dataset.pref) {
      const v = t.dataset.val;
      state[t.dataset.pref] = t.dataset.pref === "theme" ? v : Number(v);
      render();
      return;
    }
    if (t.dataset.setSpeed) { state.speed = Number(t.dataset.setSpeed); openSheet("speed"); renderPlayers(); return; }
    if (t.dataset.sleep) { state.sleep = t.dataset.sleep === "off" ? null : t.dataset.sleep; closeSheet(); toast(state.sleep ? "Sleep timer set" : "Sleep timer off"); renderPlayers(); return; }
    if (t.dataset.saveBm != null) {
      state.bookmarks.unshift({ episodeId: state.playingId, at: state.position, note: $("bm-note")?.value || "Bookmark" });
      closeSheet(); toast("Bookmark saved"); return;
    }
    if (t.dataset.addRss != null) {
      const url = $("rss-url")?.value.trim();
      if (!/^https?:\/\//.test(url || "")) { toast("That does not look like a valid http or https URL."); return; }
      closeSheet(); toast("Feed added"); return;
    }
    if (t.dataset.importOpml != null) { closeSheet(); toast("Imported subscriptions"); return; }
    if (t.dataset.paste != null) { $("rss-url").value = "https://feeds.example/independent"; return; }
    if (t.dataset.closeNp != null) { state.npOpen = false; state.panel = false; renderPlayers(); return; }
    if (t.dataset.togglePanel != null) { if (state.playingId) { state.panel = !state.panel; renderPlayers(); } return; }
    if (t.dataset.skip) {
      if (state.liveId) return;
      const e = epById(state.playingId); if (!e) return;
      state.position = Math.max(0, Math.min(e.duration, state.position + (t.dataset.skip === "1" ? state.skipFwd : -state.skipBack)));
      updateTimes(); return;
    }
    if (t.dataset.next != null) { playNext(); return; }
    if (t.dataset.prev != null) { state.position = 0; updateTimes(); return; }
    if (t.dataset.stop != null) { ev.stopPropagation(); state.playingId = null; state.liveId = null; state.playing = false; render(); return; }
    if (t.dataset.media) { state.media = t.dataset.media; renderPlayers(); return; }
  });

  document.addEventListener("input", (ev) => {
    if (ev.target.id === "discover-q") { state.discoverQuery = ev.target.value; renderMain(); $("discover-q")?.focus(); }
    if (ev.target.id === "radio-q") { state.radioQuery = ev.target.value; renderMain(); $("radio-q")?.focus(); }
    if (ev.target.id === "lib-q") { state.libQuery = ev.target.value; renderMain(); $("lib-q")?.focus(); }
    if (ev.target.matches("[data-seek]")) {
      state.position = Number(ev.target.value);
      updateTimes();
    }
    if (ev.target.matches("[data-speed]")) {
      state.speed = Number(ev.target.value);
    }
  });

  $("main").addEventListener("scroll", () => {
    if (wide()) return;
    const top = $("main").scrollTop;
    const next = top > 24;
    if (next !== state.miniCompact) { state.miniCompact = next; renderPlayers(); }
  });

  document.addEventListener("keydown", (ev) => {
    if (ev.target.matches("input, textarea")) return;
    if (ev.code === "Space") { ev.preventDefault(); togglePlay(); }
    if (ev.key === "ArrowRight") { state.position += state.skipFwd; updateTimes(); }
    if (ev.key === "ArrowLeft") { state.position = Math.max(0, state.position - state.skipBack); updateTimes(); }
    if (ev.key === "k" && (ev.ctrlKey || ev.metaKey)) { ev.preventDefault(); go("discover"); setTimeout(() => $("discover-q")?.focus(), 0); }
    if (ev.key === "Escape") { state.panel = false; state.npOpen = false; closeSheet(); renderPlayers(); }
  });

  window.addEventListener("resize", () => render());
  setInterval(tick, 1000);
  render();
})();
