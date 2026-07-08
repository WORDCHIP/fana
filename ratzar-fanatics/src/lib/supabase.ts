class SupabaseQueryBuilder {
  private table: string;
  private selectFields: string = '*';
  private eqs: { col: string; val: any }[] = [];
  private orderVal: { col: string; ascending: boolean } | null = null;
  private limitCount: number | null = null;
  private isSingle: boolean = false;
  private isDelete: boolean = false;

  constructor(table: string) {
    this.table = table;
  }

  select(fields: string = '*') {
    this.selectFields = fields;
    return this;
  }

  eq(col: string, val: any) {
    this.eqs.push({ col, val });
    return this;
  }

  neq(col: string, val: any) {
    // Map as eq logic or simple filters
    return this;
  }

  order(col: string, opts = { ascending: true }) {
    this.orderVal = { col, ascending: opts.ascending };
    return this;
  }

  limit(n: number) {
    this.limitCount = n;
    return this;
  }

  single() {
    this.isSingle = true;
    return this;
  }

  delete() {
    this.isDelete = true;
    return this;
  }

  async insert(data: any[]) {
    try {
      const res = await fetch('/api/db/insert', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ table: this.table, data })
      });
      return await res.json();
    } catch (err: any) {
      return { data: null, error: { message: err.message } };
    }
  }

  async upsert(data: any, options?: any) {
    try {
      const res = await fetch('/api/db/insert', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ table: this.table, data })
      });
      return await res.json();
    } catch (err: any) {
      return { data: null, error: { message: err.message } };
    }
  }

  async then(onfulfilled?: any, onrejected?: any) {
    try {
      let result;
      if (this.isDelete) {
        const res = await fetch('/api/db/delete', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ table: this.table, eqs: this.eqs })
        });
        result = await res.json();
      } else {
        const url = new URL('/api/db/select', window.location.origin);
        url.searchParams.set('table', this.table);
        url.searchParams.set('select', this.selectFields);
        if (this.eqs.length > 0) {
          url.searchParams.set('eqs', JSON.stringify(this.eqs));
        }
        if (this.orderVal) {
          url.searchParams.set('order', JSON.stringify(this.orderVal));
        }
        if (this.isSingle) {
          url.searchParams.set('single', 'true');
        }
        const res = await fetch(url.toString());
        result = await res.json();
      }
      if (onfulfilled) return onfulfilled(result);
      return result;
    } catch (err) {
      if (onrejected) return onrejected(err);
      throw err;
    }
  }
}

class SupabaseStorageBucket {
  private bucket: string;

  constructor(bucket: string) {
    this.bucket = bucket;
  }

  async upload(filePath: string, file: File, options?: any) {
    try {
      const url = `/api/db/storage/upload?filePath=${encodeURIComponent(filePath)}`;
      const res = await fetch(url, {
        method: 'POST',
        headers: {
          'Content-Type': file.type || 'image/jpeg'
        },
        body: file
      });
      return await res.json();
    } catch (err: any) {
      return { data: null, error: { message: err.message } };
    }
  }

  getPublicUrl(filePath: string) {
    const cleanPath = filePath.replace(/^\/+/, '');
    const supabaseUrl = (import.meta as any).env.VITE_SUPABASE_URL;
    return { data: { publicUrl: `${supabaseUrl}/storage/v1/object/public/${this.bucket}/${cleanPath}` } };
  }
}

class SupabaseClientMock {
  from(table: string) {
    return new SupabaseQueryBuilder(table);
  }

  storage = {
    from: (bucket: string) => {
      return new SupabaseStorageBucket(bucket);
    }
  };

  channel(name: string) {
    const listeners: any[] = [];
    let sse: EventSource | null = null;

    const channelObj = {
      on(event: string, filter: any, callback: Function) {
        listeners.push({ event, filter, callback });
        return this;
      },
      subscribe() {
        sse = new EventSource('/api/db/realtime');
        sse.onmessage = (e) => {
          try {
            const payload = JSON.parse(e.data);
            listeners.forEach((listener) => {
              if (listener.filter && listener.filter.table === payload.table) {
                listener.callback(payload);
              }
            });
          } catch (err) {
            console.error('SSE parse error:', err);
          }
        };
        return this;
      },
      unsubscribe() {
        if (sse) {
          sse.close();
        }
      }
    };
    return channelObj;
  }

  removeChannel(chan: any) {
    if (chan && chan.unsubscribe) {
      chan.unsubscribe();
    }
  }
}

export const supabase = new SupabaseClientMock() as any;

export async function getAppConfig() {
  const res = await fetch(`/api/config?t=${Date.now()}`);
  return res.json();
}
