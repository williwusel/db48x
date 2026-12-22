// Runs at the start of db50x.js, in the page and in each calculator thread.
// In a thread, an uncaught error only reaches the page as a one-line
// message without its call stack: send the whole error to Module.printErr
// of the page, which logs it (window "Sicherung" → "Protokoll").
if (typeof ENVIRONMENT_IS_PTHREAD !== 'undefined' && ENVIRONMENT_IS_PTHREAD) {
  self.addEventListener('error', (e) => {
    let text = 'Thread-Fehler: ' + e.message;
    try {
      if (typeof Asyncify !== 'undefined' && Asyncify.exportCallStack)
        text += '\nExporte: ' + Asyncify.exportCallStack.join(' > ');
    } catch (x) { /* keep the message */ }
    if (e.error && e.error.stack)
      text += '\nAufrufkette:\n' + e.error.stack;
    postMessage({ cmd: 'callHandler', handler: 'printErr', args: [text] });
  });
}
