chrome.tabs.onUpdated.addListener((tabId, changeInfo, tab) => {
  if (changeInfo.url && changeInfo.url.includes("auto_paste=true")) {
    chrome.windows.update(tab.windowId, { focused: true, drawAttention: true });

    chrome.tabs.query({}, (tabs) => {
      const existingTab = tabs.find(t => 
        t.id !== tabId && 
        t.url && t.url.includes("udm=50")
      );

      if (existingTab) {
        chrome.tabs.remove(tabId);
        chrome.windows.update(existingTab.windowId, { focused: true, drawAttention: true });
        chrome.tabs.update(existingTab.id, { active: true });
        
        setTimeout(() => {
          chrome.tabs.sendMessage(existingTab.id, { action: "COLAR_AGORA" });
        }, 400);
      }
    });
  }
});
