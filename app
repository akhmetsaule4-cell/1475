const Store = {
  KEY: 'mentalcare_v1',

  load() {
    try {
      return JSON.parse(localStorage.getItem(this.KEY)) || this.empty();
    } catch {
      return this.empty();
    }
  },

  empty() {
    return {
      user: null,
      moodLog: [],
      dailyProgress: {},
      achievements: [],
    };
  },

  save(state) {
    localStorage.setItem(this.KEY, JSON.stringify(state));
  },

  get() { return this.load(); },

  update(fn) {
    const state = this.load();
    fn(state);
    this.save(state);
    return state;
  },

  todayKey() {
    return new Date().toISOString().slice(0, 10);
  },
};