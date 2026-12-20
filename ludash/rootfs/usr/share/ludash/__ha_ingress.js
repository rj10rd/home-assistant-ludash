(function () {
  var match = window.location.pathname.match(/^(\/api\/hassio_ingress\/[^/]+)/);
  if (!match) return;
  var prefix = match[1];
  var rest = window.location.pathname.slice(prefix.length) || "/";
  window.history.replaceState(
    window.history.state,
    "",
    rest + window.location.search + window.location.hash
  );

  var origFetch = window.fetch;
  window.fetch = function (input, init) {
    if (typeof input === "string") {
      if ((input === "/api" || input.indexOf("/api/") === 0) && input.indexOf(prefix) !== 0) {
        input = prefix + input;
      }
    } else if (input && typeof input.url === "string") {
      try {
        var reqUrl = new URL(input.url, window.location.origin);
        if (
          reqUrl.origin === window.location.origin &&
          (reqUrl.pathname === "/api" || reqUrl.pathname.indexOf("/api/") === 0) &&
          reqUrl.pathname.indexOf(prefix) !== 0
        ) {
          reqUrl.pathname = prefix + reqUrl.pathname;
          input = new Request(reqUrl.toString(), input);
        }
      } catch (_) {}
    }
    return origFetch.call(this, input, init);
  };

  var OrigWS = window.WebSocket;
  window.WebSocket = function (url, protocols) {
    if (typeof url === "string") {
      try {
        var wsUrl = new URL(url, window.location.origin);
        if (wsUrl.pathname.indexOf("/api/") === 0 && wsUrl.pathname.indexOf(prefix) !== 0) {
          wsUrl.pathname = prefix + wsUrl.pathname;
          url = wsUrl.toString();
        }
      } catch (_) {}
    }
    return protocols !== undefined ? new OrigWS(url, protocols) : new OrigWS(url);
  };
  window.WebSocket.prototype = OrigWS.prototype;
})();
