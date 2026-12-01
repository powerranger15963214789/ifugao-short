const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch({ executablePath: '/data/data/com.termux/files/usr/bin/chromium-browser', args: ['--no-sandbox'] });
  console.log('launched');
  await b.close();
  console.log('closed');
})();
