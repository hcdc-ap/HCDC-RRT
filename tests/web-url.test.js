// Test supabase/functions/_shared/web-url.ts (Node đọc TypeScript trực tiếp).
const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('path');
const { pathToFileURL } = require('url');

test('rrtWebUrl: trống thì về GitHub Pages, luôn đúng một dấu / cuối', async () => {
  const { rrtWebUrl } = await import(pathToFileURL(path.join(__dirname, '../supabase/functions/_shared/web-url.ts')).href);
  for (const v of [undefined, '', '  ']) assert.equal(rrtWebUrl(v), 'https://hcdc-ap.github.io/HCDC-RRT/');
  for (const v of ['https://rrt.example.vn', 'https://rrt.example.vn/', ' https://rrt.example.vn// '])
    assert.equal(rrtWebUrl(v), 'https://rrt.example.vn/');
});
