const navLinks = document.querySelectorAll(".nav-link");
const panels = document.querySelectorAll(".panel");
const panelTitle = document.getElementById("panel-title");
const toast = document.getElementById("toast");

const panelTitles = {
  dashboard: "Dashboard Overview",
  customers: "Customer Management",
  subscriptions: "Subscription Management",
  reminders: "Automated Reminder Queue",
  invoices: "Invoices, Receipts & Ledger",
  analytics: "Analytics & Insights",
  settings: "Roles & Access Control",
};

navLinks.forEach((link) => {
  link.addEventListener("click", () => {
    navLinks.forEach((item) => item.classList.remove("active"));
    panels.forEach((panel) => panel.classList.remove("active"));

    const target = link.dataset.panel;
    link.classList.add("active");
    document.getElementById(target).classList.add("active");
    panelTitle.textContent = panelTitles[target] || "Dashboard Overview";
  });
});

const reminderButtons = document.querySelectorAll("[data-action='whatsapp']");

const reminderTemplate = ({ customer, subscription, amount, due }) => {
  return `Hello ${customer},\n\nThis is a reminder that your subscription for ${subscription} is due on ${due}. Amount due: ${amount}.\n\nPay Now: https://pay.example.com/easypaisa/barcode\nRequest Extension: https://billing.example.com/request-extension\nView Invoice: https://billing.example.com/invoices/latest\nRenew Subscription: https://billing.example.com/renew\nContact Support: https://billing.example.com/support\n\nEasyPaisa Reference: EP-2481-PLK`;
};

const showToast = () => {
  toast.classList.add("show");
  setTimeout(() => toast.classList.remove("show"), 2400);
};

reminderButtons.forEach((button) => {
  button.addEventListener("click", () => {
    const message = reminderTemplate({
      customer: button.dataset.customer,
      subscription: button.dataset.subscription,
      amount: button.dataset.amount,
      due: button.dataset.due,
    });

    const phone = "923001112233";
    const url = `https://wa.me/${phone}?text=${encodeURIComponent(message)}`;
    window.open(url, "_blank", "noopener,noreferrer");
    showToast();
  });
});
