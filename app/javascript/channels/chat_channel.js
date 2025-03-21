import consumer from "./consumer";

document.addEventListener("DOMContentLoaded", () => {
  const chatForm = document.getElementById("chat-form");

  chatForm.addEventListener("submit", (e) => {
    e.preventDefault();
    const messageInput = e.target.querySelector("input[name='message']");
    const message = messageInput.value;

    // Send message via ActionCable
    chatChannel.sendMessage(message);

    // Clear input field
    messageInput.value = "";
  });
});


const chatChannel = consumer.subscriptions.create(
  { channel: "ChatChannel", chat_id: 5 }, // Replace 5 with dynamic chat_id
  {
    received(data) {
      // Update the chat UI with new messages
      const chatBox = document.querySelector("#chat-box");
      if (chatBox) {
        chatBox.innerHTML += `<p><strong>${data.user}</strong>: ${data.message}</p>`;
      }
    },

    unsubscribed() {
      if (chatBox) {
        chatBox.innerHTML += `<p><strong>Other participant already left.</strong></p>`;
      }
    },

    connected() {
      console.log("Connected to ChatChannel");
    },

    disconnected() {
      console.log("Disconnected from ChatChannel");
    },

    sendMessage(message) {
      this.perform("speak", { message: message });
    }
  }
);
