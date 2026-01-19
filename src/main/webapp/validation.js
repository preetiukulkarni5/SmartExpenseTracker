function validateAmount() {
    let amt = document.getElementById("amount").value;
    if (amt <= 0) {
        alert("Amount must be greater than zero");
        return false;
    }
    return true;
}
