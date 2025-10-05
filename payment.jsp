<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>🎉 Event Payment Portal</title>
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e8f5e9, #dcedc8);
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 480px;
            margin: 80px auto;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(34, 139, 34, 0.2);
            padding: 35px;
            text-align: center;
            animation: fadeIn 1.2s ease;
        }

        h2 {
            color: #2e7d32;
            margin-bottom: 10px;
            font-size: 28px;
        }

        .quote {
            font-style: italic;
            font-size: 16px;
            color: #4caf50;
            background-color: #e8f5e9;
            padding: 10px 15px;
            border-left: 4px solid #66bb6a;
            margin: 20px 0;
            border-radius: 8px;
            animation: fadeInUp 1s ease;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 14px;
            margin-bottom: 18px;
            border: 1px solid #c8e6c9;
            border-radius: 10px;
            font-size: 16px;
        }

        button {
            width: 100%;
            background-color: #43a047;
            color: white;
            padding: 14px;
            font-size: 18px;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
        }

        button:hover {
            background-color: #2e7d32;
            transform: scale(1.02);
        }

        .btn-small {
            background-color: #66bb6a;
            color: white;
            padding: 10px 18px;
            font-size: 14px;
            font-weight: 500;
            border-radius: 8px;
            text-decoration: none;
            border: none;
            display: inline-block;
            transition: background-color 0.3s, transform 0.2s;
        }

        .btn-small:hover {
            background-color: #388e3c;
            transform: scale(1.03);
        }

        .logout {
            background-color: #e53935;
        }

        .logout:hover {
            background-color: #c62828;
        }

        .footer {
            text-align: center;
            font-size: 13px;
            margin-top: 30px;
            color: #555;
        }

        .footer img {
            height: 20px;
            vertical-align: middle;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.98); }
            to { opacity: 1; transform: scale(1); }
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>💸 Event Payment</h2>
    <div class="quote">"Kindness is the currency that never loses value." 💚</div>

    <input type="text" id="name" placeholder="Enter your name" required />
    <input type="number" id="amount" placeholder="Enter amount (₹)" min="1" required />
    <button onclick="payNow()">💰 Pay with Razorpay</button>

    <!-- View Events & Logout buttons -->
    <div style="margin-top: 16px; display: flex; justify-content: center; gap: 10px; flex-wrap: wrap;">
        <a href="/view-events" class="btn-small">← Back</a>
        <a href="/logout" class="btn-small logout">Logout</a>
    </div>

    <div class="footer">
        Secured by <img src="https://razorpay.com/favicon.png" alt="Razorpay Logo" /> Razorpay
    </div>
</div>

<script>
    function payNow() {
        const name = document.getElementById("name").value.trim();
        const amount = document.getElementById("amount").value;

        if (!name || amount <= 0) {
            alert("🚨 Please enter your name and a valid amount.");
            return;
        }

        fetch("/create-order", {
            method: "POST",
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: "amount=" + amount
        })
        .then(response => response.json())
        .then(orderData => {
            const options = {
                key: "rzp_test_ZMaPxBdTWMlj9G", // Replace with your real Razorpay Key ID
                amount: orderData.amount,
                currency: "INR",
                name: "Event Payment",
                description: `A noble gesture by ${name}`,
                order_id: orderData.id,
                handler: function (response) {
                    alert(`🎉 Thank you, ${name}!\nYou’ve just contributed ₹${amount} to greatness.\n\nPayment ID:\n${response.razorpay_payment_id}`);
                },
                prefill: {
                    name: name,
                    email: "user@example.com",
                    contact: "9876543210"
                },
                theme: {
                    color: "#43a047"
                }
            };

            const rzp = new Razorpay(options);
            rzp.open();

            rzp.on('payment.failed', function (response) {
                alert("💔 Payment Failed:\n" + response.error.description + "\nPlease try again!");
            });
        })
        .catch(error => {
            console.error("Error:", error);
            alert("⚠️ Unable to create order. Please try again later.");
        });
    }
</script>

</body>
</html>
