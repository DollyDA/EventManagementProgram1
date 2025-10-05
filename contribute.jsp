<!-- Razorpay Script -->
<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<!-- Razorpay Payment Form -->
<input type="number" id="amount" name="amount" placeholder="Enter Amount" required />
<input type="text" id="email" name="email" placeholder="Email" required />
<input type="text" id="name" name="name" placeholder="Name" required />

<button type="button" onclick="payNow()">Pay with Razorpay</button>

<script>
    function payNow() {
        const amount = document.getElementById("amount").value;
        const email = document.getElementById("email").value;
        const name = document.getElementById("name").value;

        fetch("/create-order?amount=" + amount, { method: "POST" })
            .then(res => res.json())
            .then(order => {
                var options = {
                    "key": "YOUR_KEY_ID", // Razorpay Key ID
                    "amount": order.amount,
                    "currency": "INR",
                    "name": "Event Contribution",
                    "description": "Donation",
                    "order_id": order.id,
                    "handler": function (response) {
                        alert("Payment successful. Payment ID: " + response.razorpay_payment_id);
                        // TODO: Call your backend to save contribution details here
                    },
                    "prefill": {
                        "name": name,
                        "email": email
                    },
                    "theme": {
                        "color": "#3399cc"
                    }
                };
                var rzp = new Razorpay(options);
                rzp.open();
            })
            .catch(err => {
                alert("Payment error!");
                console.error(err);
            });
    }
</script>
