@GetMapping("/logout")
public String logout(HttpSession session) {
    session.invalidate(); // Destroy the session
    return "redirect:/goodbye"; // Redirect to thank you page
}
