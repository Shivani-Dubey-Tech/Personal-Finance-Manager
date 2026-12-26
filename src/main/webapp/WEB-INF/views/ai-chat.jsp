
<%@ page contentType="text/html;charset=UTF-8" isELIgnored="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Finance AI Assistant</title>

<style>
:root {
    --navy: #eef5fb;
    --navy-light: #f3f7fc;
    --card: #ffffff;
    --teal: #0d9488;
    --teal-dark: #0f766e;
    --text: #17365d;
    --muted: #64748b;
    --border: #dce7f2;
}

* {
    box-sizing: border-box;
    font-family: 'Segoe UI', system-ui, sans-serif;
}

body {
    margin: 0;
    min-height: 100vh;
    padding: 30px 16px;
    display: flex;
    align-items: center;
    justify-content: center;
    background:
        radial-gradient(ellipse at top left, #e1f3f1 0%, transparent 48%),
        var(--navy);
    color: var(--text);
}

.ai-chat-container {
    width: min(100%, 650px);
    height: min(760px, calc(100vh - 60px));
    min-height: 400px;
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 22px;
    box-shadow: 0 18px 45px rgba(23, 54, 93, 0.10);
    display: flex;
    flex-direction: column;
    overflow: hidden;
}

.ai-header {
    display: flex;
    align-items: center;
    gap: 14px;
    padding: 20px 24px;
    background: #ffffff;
    border-bottom: 1px solid var(--border);
}

.ai-avatar {
    width: 46px;
    height: 46px;
    flex-shrink: 0;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 15px;
    background: #e6f7f3;
    border: 1px solid #bce9df;
    font-size: 24px;
    color: var(--teal);
}

.ai-header-text {
    flex: 1;
}

.ai-header h1 {
    margin: 0;
    color: var(--text);
    font-size: 19px;
    font-weight: 750;
}

.ai-header p {
    margin: 5px 0 0;
    color: var(--muted);
    font-size: 12px;
}

.status-dot {
    display: inline-block;
    width: 7px;
    height: 7px;
    margin-right: 5px;
    border-radius: 50%;
    background: var(--teal);
}

.ai-messages {
    flex: 1;
    min-height: 0;
    padding: 22px;
    overflow-y: auto;
    background: #f5f9fd;
    display: flex;
    flex-direction: column;
    gap: 14px;
    scroll-behavior: smooth;
}

.welcome-message {
    margin: auto 0;
    padding: 24px 14px;
    text-align: center;
    color: var(--muted);
}

.welcome-icon {
    font-size: 36px;
    margin-bottom: 12px;
}

.welcome-message h2 {
    color: var(--text);
    font-size: 19px;
    margin: 0 0 8px;
}

.welcome-message p {
    max-width: 340px;
    margin: 0 auto;
    font-size: 13px;
    line-height: 1.7;
}

.msg {
    max-width: 84%;
    padding: 13px 16px;
    border-radius: 17px;
    font-size: 14px;
    line-height: 1.7;
    animation: fadeIn 0.2s ease;
    overflow-wrap: anywhere;
}

.msg.user {
    align-self: flex-end;
    margin-left: auto;
    color: #ffffff;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    border-bottom-right-radius: 5px;
    box-shadow: 0 7px 18px rgba(13, 148, 136, 0.12);
}

.msg.ai {
    align-self: flex-start;
    width: fit-content;
    max-width: 100%;
    margin-right: auto;
    color: #17365d;
    background: #ffffff;
    border: 1px solid var(--border);
    border-bottom-left-radius: 5px;
}

.msg.ai .typing {
    font-size: 12px;
    color: var(--teal);
    margin-bottom: 8px;
}

.msg.ai .ai-text {
    white-space: pre-wrap;
    overflow-wrap: anywhere;
    line-height: 1.75;
}

.section-title {
    font-weight: 800;
    color: var(--teal-dark);
    margin: 12px 0 7px;
}

.bullet {
    display: block;
    padding-left: 15px;
    position: relative;
    margin: 6px 0;
}

.bullet::before {
    content: "•";
    color: var(--teal);
    position: absolute;
    left: 0;
    top: 0;
}

.money {
    display: inline-block;
    background: #e6f7f3;
    color: var(--teal-dark);
    padding: 1px 6px;
    border-radius: 7px;
    font-weight: 750;
}

.ai-input-area {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 16px;
    background: #ffffff;
    border-top: 1px solid var(--border);
}

.ai-input-area input {
    flex: 1;
    min-width: 0;
    height: 46px;
    padding: 0 15px;
    border-radius: 12px;
    border: 1px solid var(--border);
    background: #f8fafc;
    color: var(--text);
    font-size: 14px;
    outline: none;
}

.ai-input-area input::placeholder {
    color: #94a3b8;
}

.ai-input-area input:focus {
    border-color: var(--teal);
    box-shadow: 0 0 0 3px rgba(13, 148, 136, 0.1);
}

.ai-input-area button {
    min-width: 88px;
    height: 46px;
    padding: 0 18px;
    background: linear-gradient(135deg, #14b8a6, #0d9488);
    color: #ffffff;
    border: none;
    border-radius: 12px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 750;
    transition: transform 0.2s ease;
}

.ai-input-area button:hover {
    transform: translateY(-1px);
}

.ai-input-area button:disabled {
    opacity: 0.6;
    cursor: not-allowed;
    transform: none;
}

.ai-messages::-webkit-scrollbar {
    width: 7px;
}

.ai-messages::-webkit-scrollbar-thumb {
    background: #cbd8e5;
    border-radius: 10px;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(4px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@media (max-width: 600px) {
    body {
        padding: 0;
    }

    .ai-chat-container {
        width: 100%;
        height: 100dvh;
        min-height: 0;
        border-radius: 0;
        border: none;
    }

    .ai-header {
        padding: 16px;
    }

    .ai-messages {
        padding: 16px;
    }

    .msg {
        max-width: 92%;
    }

    .ai-input-area {
        padding: 12px;
    }

    .ai-input-area button {
        min-width: 72px;
        padding: 0 12px;
    }
}
</style>
</head>

<body>

<div class="ai-chat-container">

    <div class="ai-header">
        <div class="ai-avatar">&#129302;</div>
        <div class="ai-header-text">
            <h1>Finance AI Assistant</h1>
            <p><span class="status-dot"></span>Personal finance support</p>
        </div>
    </div>

    <div id="messages" class="ai-messages">
        <div class="welcome-message" id="welcomeMessage">
            <div class="welcome-icon">&#128161;</div>
            <h2>How can I help you?</h2>
            <p>Ask about your expenses, income, budgets or financial reports.</p>
        </div>
    </div>

    <div class="ai-input-area">
        <input type="text" id="question"
               placeholder="Ask about expenses, budget, reports..."
               autocomplete="off">
        <button type="button" id="sendButton" onclick="send()">Send &#10148;</button>
    </div>

</div>

<script>
var CTX = "<%= request.getContextPath() %>";
var activeStream = null;
var isSending = false;

function escapeHtml(value) {
    return String(value || "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
}

function normalizeText(text) {
    return String(text || "")
        .replace(/\r/g, "")
        .replace(/\s+([,.:;!?])/g, "$1")
        .replace(/₹\s+/g, "₹")
        .replace(/(\d)\s*,\s*(\d)/g, "$1,$2")
        .replace(/(\d)\s*\.\s*(\d)/g, "$1.$2")
        .replace(/[ \t]{2,}/g, " ");
}

function boldLabel(line) {
    return line.replace(
        /^([A-Za-z][A-Za-z0-9 /()&-]*):\s*/,
        "<b>$1:</b> "
    );
}

function toPrettyHtml(fullText) {
    var text = normalizeText(fullText);

    text = text.replace(/\*\*(.+?)\*\*/g, "__BOLD__$1__ENDBOLD__");

    text = text.replace(/📌/g, "\n📌")
               .replace(/📊/g, "\n📊")
               .replace(/✅/g, "\n✅")
               .replace(/🎯/g, "\n🎯")
               .replace(/📈/g, "\n📈");

    text = text.replace(/\s+•\s+/g, "\n• ");

    text = text.replace(/₹[\d,]+(?:\.\d+)?/g, function(match) {
        return "__MONEY__" + match + "__ENDMONEY__";
    });

    var safe = escapeHtml(text);

    safe = safe.replace(/__BOLD__/g, "<b>")
               .replace(/__ENDBOLD__/g, "</b>");

    safe = safe.replace(/__MONEY__/g, '<span class="money">')
               .replace(/__ENDMONEY__/g, "</span>");

    var lines = safe.split("\n")
        .map(function(line) { return line.trim(); })
        .filter(Boolean);

    var html = "";

    for (var i = 0; i < lines.length; i++) {
        var line = lines[i];

        if (/^[📌📊✅🎯📈]/u.test(line)) {
            html += '<div class="section-title">' + line + '</div>';
            continue;
        }

        if (line.indexOf("• ") === 0) {
            html += '<span class="bullet">' +
                boldLabel(line.substring(2)) + '</span>';
            continue;
        }

        if (/^\d+\.\s+/.test(line)) {
            html += '<span class="bullet">' +
                line.replace(/^\d+\.\s+/, "") + '</span>';
            continue;
        }

        if (line.indexOf("- ") === 0) {
            html += '<span class="bullet">' +
                line.substring(2) + '</span>';
            continue;
        }

        html += '<div>' + boldLabel(line) + '</div>';
    }

    return html || "<div>…</div>";
}

function send() {
    var input = document.getElementById("question");
    var button = document.getElementById("sendButton");
    var chat = document.getElementById("messages");
    var question = input.value.trim();

    if (!question || isSending) {
        return;
    }

    var welcome = document.getElementById("welcomeMessage");
    if (welcome) {
        welcome.remove();
    }

    isSending = true;
    button.disabled = true;

    var userDiv = document.createElement("div");
    userDiv.className = "msg user";
    userDiv.textContent = question;
    chat.appendChild(userDiv);

    var aiDiv = document.createElement("div");
    aiDiv.className = "msg ai";
    aiDiv.innerHTML =
        '<div class="typing">Thinking…</div><div class="ai-text"></div>';
    chat.appendChild(aiDiv);

    var aiText = aiDiv.querySelector(".ai-text");
    var typing = aiDiv.querySelector(".typing");
    var buffer = "";
    var finished = false;

    function finishStream() {
        if (finished) return;
        finished = true;

        if (typing) typing.remove();
        if (activeStream) {
            activeStream.close();
            activeStream = null;
        }

        isSending = false;
        button.disabled = false;
        input.focus();
    }

    function showError(message) {
        if (!buffer) {
            aiText.textContent = message;
        }
    }

    input.value = "";
    chat.scrollTop = chat.scrollHeight;

    var url = CTX + "/ai/ask-stream?question=" +
        encodeURIComponent(question);

    var stream;

    try {
        stream = new EventSource(url);
        activeStream = stream;
    } catch (error) {
        showError("Unable to start the AI connection. Please try again.");
        finishStream();
        return;
    }

    stream.onmessage = function(event) {
        if (typing) {
            typing.remove();
            typing = null;
        }

        try {
            var result = JSON.parse(event.data);
            buffer += (result.t || "");
        } catch (error) {
            buffer += (event.data || "");
        }

        aiText.innerHTML = toPrettyHtml(buffer);
        chat.scrollTop = chat.scrollHeight;
    };

    stream.onerror = function() {
        finishStream();

        if (!buffer) {
            showError("AI connection failed. Please check the server and try again.");
        }
    };
}

document.getElementById("question").addEventListener("keydown", function(event) {
    if (event.key === "Enter") {
        event.preventDefault();
        send();
    }
});
</script>

</body>
</html>
