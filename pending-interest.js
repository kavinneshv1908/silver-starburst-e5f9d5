
function updatePendingInterest(customers) {
  let overall = 0;
  let flat = 0;
  let personal = 0;

  customers.forEach(customer => {
    const pending = Math.max(
      0,
      Number(customer.totalInterest || 0) -
      Number(customer.interestPaid || 0)
    );

    overall += pending;

    if (customer.loanType === "Flat") {
      flat += pending;
    }

    if (customer.loanType === "Personal") {
      personal += pending;
    }
  });

  document.getElementById("overallPendingInterest").textContent =
    "₹ " + overall.toFixed(2);

  document.getElementById("flatPendingInterest").textContent =
    "₹ " + flat.toFixed(2);

  document.getElementById("personalPendingInterest").textContent =
    "₹ " + personal.toFixed(2);
}
