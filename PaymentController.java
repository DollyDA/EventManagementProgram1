package com.example.demo.controller;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;
import org.json.JSONObject;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
public class PaymentController {

    @GetMapping("/payment-page")
    public String paymentPage() {
        return "payment"; // maps to /WEB-INF/views/payment.jsp
    }
   
    @ResponseBody
    @PostMapping("/create-order")
    public String createOrder(@RequestParam("amount") int amount) {
        try {
            RazorpayClient client = new RazorpayClient("rzp_test_ZMaPxBdTWMlj9G", "QApsHX4T2JHD2NPImjpGNMJS");

            JSONObject orderRequest = new JSONObject();
            orderRequest.put("amount", amount * 100); // paise
            orderRequest.put("currency", "INR");
            orderRequest.put("receipt", "txn_" + System.currentTimeMillis());

            Order order = client.orders.create(orderRequest);
            return order.toString();

        } catch (RazorpayException e) {
            e.printStackTrace();
            return "{\"error\": \"Unable to create order\"}";
        }
    }
}
