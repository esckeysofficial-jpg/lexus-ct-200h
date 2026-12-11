// Dev preview only (added by web/build.sh for the /dev/ build).
// Keeps dev data apart from the real log: on this device it uses its own storage keys,
// and in the cloud it uses the Firestore collection "logs-dev" instead of "logs".
window.DATA_NS = '-dev';
document.addEventListener('DOMContentLoaded', function () {
  var b = document.createElement('div');
  b.textContent = 'DEV PREVIEW · test data only';
  b.style.cssText = 'position:fixed;left:50%;bottom:8px;transform:translateX(-50%);z-index:99999;' +
    'background:#e5484d;color:#fff;font:600 11px/1 system-ui,sans-serif;letter-spacing:.06em;' +
    'padding:5px 10px;border-radius:999px;pointer-events:none;opacity:.9';
  document.body.appendChild(b);
});
