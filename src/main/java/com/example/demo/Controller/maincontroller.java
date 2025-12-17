package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.example.demo.DAO.UserRepository;
import com.example.demo.Model.User;
import jakarta.servlet.http.HttpSession;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/user")
public class maincontroller {
    @Autowired
    UserRepository repo;

    @Autowired
    HttpSession session;

    // --- QUẢN LÝ NGƯỜI DÙNG ---
    @GetMapping("/index")
    public String index(Model model) {
        model.addAttribute("items", repo.findAll());
        // Khởi tạo user trống cho form
        if (!model.containsAttribute("user")) {
            model.addAttribute("user", new User());
        }
        return "index";
    }

    @PostMapping("/create")
    public String create(@ModelAttribute("user") User item) {
        repo.save(item);
        return "redirect:/user/index";
    }

    @GetMapping("/edit")
    public String edit(@RequestParam("id") String id, Model model) {
        repo.findById(id).ifPresent(user -> model.addAttribute("user", user));
        model.addAttribute("items", repo.findAll());
        return "index";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") String id) {
        repo.deleteById(id);
        return "redirect:/user/index";
    }

    // --- BẢO MẬT: LOGIN / LOGOUT  ---
    @GetMapping("/login")
    public String loginPage() {
        return "login"; // Trả về trang login.jsp
    }

    @PostMapping("/login")
    public String login(@RequestParam("id") String id, 
                        @RequestParam("password") String pw, 
                        Model model) {
        Optional<User> user = repo.findById(id);
        if (user.isPresent() && user.get().getPassword().equals(pw)) {
            session.setAttribute("user_logged", user.get());
            return "redirect:/user/index";
        }
        model.addAttribute("message", "Sai tài khoản hoặc mật khẩu!");
        return "login";
    }

    @GetMapping("/logout")
    public String logout() {
        session.removeAttribute("user_logged");
        return "redirect:/user/login";
    }
    
    
    @GetMapping("/search")
    public String search(@RequestParam("keywords") String keywords, Model model) {
        // Gọi phương thức trong Repository đã tạo 
        List<User> list = repo.findByFullnameContaining(keywords);
        model.addAttribute("items", list);
        
        // Luôn gửi kèm object user trống để form không bị lỗi Null [cite: 8]
        model.addAttribute("user", new User()); 
        return "index"; 
    }
}