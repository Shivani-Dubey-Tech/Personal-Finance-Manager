
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>

<!-- Floating AI Button -->
<button type="button" id="aiBtn" aria-label="Open AI Assistant"
        aria-expanded="false" title="AI Finance Assistant">
    <span class="ai-icon">✦</span>
    <span class="ai-label">AI</span>
</button>

<!-- AI Chat Box -->
<div id="aiBox" role="dialog" aria-label="AI Finance Assistant" aria-hidden="true">
    <div class="ai-header">
        <div class="ai-heading">
            <div class="ai-avatar">✦</div>
            <div>
                <h3>AI Finance Assistant</h3>
                <p><span class="status-dot"></span> Ready to help</p>
            </div>
        </div>

        <button type="button" id="aiClose" aria-label="Close AI Assistant"
                title="Close">&times;</button>
    </div>

    <iframe
        src="${pageContext.request.contextPath}/ai/chat"
        title="AI Finance Assistant Chat"
        loading="lazy">
    </iframe>
</div>

<style>
    #aiBtn,
    #aiBox,
    #aiBox * {
        box-sizing: border-box;
    }

    #aiBtn {
        position: fixed;
        right: 24px;
        bottom: 24px;
        z-index: 9998;
        width: 62px;
        height: 62px;
        border: 1px solid #80d8ca;
        border-radius: 50%;
        background: linear-gradient(145deg, #14b8a6, #0d9488);
        color: #ffffff;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 2px;
        box-shadow: 0 8px 26px rgba(13, 148, 136, 0.25);
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    #aiBtn:hover {
        transform: translateY(-3px);
        box-shadow: 0 12px 32px rgba(13, 148, 136, 0.35);
    }

    #aiBtn:focus-visible,
    #aiClose:focus-visible {
        outline: 2px solid #0d9488;
        outline-offset: 4px;
    }

    #aiBtn .ai-icon {
        font-size: 27px;
        line-height: 1;
    }

    #aiBtn .ai-label {
        font-size: 11px;
        font-weight: 800;
    }

    #aiBox {
        position: fixed;
        right: 24px;
        bottom: 100px;
        z-index: 9999;
        width: min(390px, calc(100vw - 28px));
        height: min(560px, calc(100dvh - 125px));
        min-height: 280px;
        overflow: hidden;
        display: none;
        flex-direction: column;
        background: #ffffff;
        border: 1px solid #dce7f2;
        border-radius: 18px;
        box-shadow: 0 22px 60px rgba(23, 54, 93, 0.18);
    }

    #aiBox.is-open {
        display: flex;
        animation: aiAppear 0.2s ease-out;
    }

    .ai-header {
        flex: 0 0 auto;
        min-height: 76px;
        padding: 14px 16px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        background: #ffffff;
        border-bottom: 1px solid #dce7f2;
    }

    .ai-heading {
        display: flex;
        align-items: center;
        gap: 11px;
    }

    .ai-avatar {
        width: 43px;
        height: 43px;
        flex-shrink: 0;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 13px;
        background: #e6f7f3;
        border: 1px solid #bce9df;
        color: #0d9488;
        font-size: 25px;
    }

    .ai-header h3 {
        margin: 0 0 5px;
        color: #17365d;
        font-size: 14px;
        font-weight: 700;
    }

    .ai-header p {
        margin: 0;
        color: #64748b;
        font-size: 12px;
    }

    .status-dot {
        display: inline-block;
        width: 7px;
        height: 7px;
        margin-right: 5px;
        border-radius: 50%;
        background: #0d9488;
    }

    #aiClose {
        width: 34px;
        height: 34px;
        flex-shrink: 0;
        border: 1px solid #dce7f2;
        border-radius: 9px;
        background: #f3f7fc;
        color: #526782;
        font-size: 25px;
        line-height: 1;
        cursor: pointer;
    }

    #aiClose:hover {
        background: #e6f7f3;
        color: #0d9488;
    }

    #aiBox iframe {
        display: block;
        width: 100%;
        flex: 1 1 auto;
        min-height: 0;
        border: 0;
        background: #ffffff;
    }

    @keyframes aiAppear {
        from {
            opacity: 0;
            transform: translateY(8px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @media (max-width: 480px) {
        #aiBtn {
            right: 16px;
            bottom: 16px;
            width: 56px;
            height: 56px;
        }

        #aiBox {
            right: 10px;
            bottom: 82px;
            width: calc(100vw - 20px);
            height: calc(100dvh - 105px);
            max-height: 620px;
            border-radius: 15px;
        }
    }

    @media (prefers-reduced-motion: reduce) {
        #aiBtn,
        #aiBox.is-open {
            animation: none;
            transition: none;
        }
    }
</style>

<script>
(function () {
    const btn = document.getElementById("aiBtn");
    const box = document.getElementById("aiBox");
    const closeBtn = document.getElementById("aiClose");

    if (!btn || !box || !closeBtn || box.dataset.initialized === "true") {
        return;
    }

    box.dataset.initialized = "true";

    function openChat() {
        box.classList.add("is-open");
        box.setAttribute("aria-hidden", "false");
        btn.setAttribute("aria-expanded", "true");
    }

    function closeChat() {
        box.classList.remove("is-open");
        box.setAttribute("aria-hidden", "true");
        btn.setAttribute("aria-expanded", "false");
        btn.focus();
    }

    btn.addEventListener("click", function () {
        if (box.classList.contains("is-open")) {
            closeChat();
        } else {
            openChat();
        }
    });

    closeBtn.addEventListener("click", closeChat);

    document.addEventListener("keydown", function (event) {
        if (event.key === "Escape" && box.classList.contains("is-open")) {
            closeChat();
        }
    });
})();
</script>
