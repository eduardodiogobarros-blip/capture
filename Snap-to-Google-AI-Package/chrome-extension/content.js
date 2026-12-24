if (window.location.hostname.includes("google.com")) {
  async function executarUploadEEnvio() {
    if (window.location.search.includes("auto_paste=true")) {
      const urlObj = new URL(window.location.href);
      urlObj.searchParams.delete("auto_paste");
      window.history.replaceState({}, document.title, urlObj.toString());
    }

    const interval = setInterval(async () => {
      const promptBox = document.querySelector('textarea[name="q"], div[contenteditable="true"], textarea');

      if (promptBox) {
        clearInterval(interval);
        promptBox.focus();

        try {
          const imgUrl = chrome.runtime.getURL("ultima_captura.png") + "?t=" + Date.now();
          const response = await fetch(imgUrl);
          const blob = await response.blob();
          const file = new File([blob], "captura.png", { type: "image/png" });

          const dataTransfer = new DataTransfer();
          dataTransfer.items.add(file);

          const fileInput = document.querySelector('input[type="file"]');
          if (fileInput) {
            fileInput.files = dataTransfer.files;
            fileInput.dispatchEvent(new Event('change', { bubbles: true }));
          }

          const pasteEvent = new ClipboardEvent('paste', {
            bubbles: true,
            cancelable: true,
            clipboardData: dataTransfer
          });
          promptBox.dispatchEvent(pasteEvent);

          aguardarUploadEEnviar();
        } catch (err) {
          console.error("Error loading image from extension:", err);
        }
      }
    }, 500);
  }

  function aguardarUploadEEnviar() {
    let tentativas = 0;
    const checkUpload = setInterval(() => {
      tentativas++;
      const sendBtn = document.querySelector(
        'button[aria-label*="Enviar"], button[aria-label*="Send"], button[aria-label*="Pesquisar"], button[aria-label*="Search"], button[type="submit"]'
      );
      const temImagem = document.querySelector('img[src^="blob:"], img[src^="data:image"]');
      
      if (temImagem && sendBtn && !sendBtn.disabled && sendBtn.getAttribute('aria-disabled') !== 'true') {
        clearInterval(checkUpload);
        setTimeout(() => sendBtn.click(), 400);
      }

      if (tentativas > 25) clearInterval(checkUpload);
    }, 400);
  }

  if (window.location.search.includes("auto_paste=true")) {
    executarUploadEEnvio();
  }

  chrome.runtime.onMessage.addListener((msg) => {
    if (msg.action === "COLAR_AGORA") {
      executarUploadEEnvio();
    }
  });
}
