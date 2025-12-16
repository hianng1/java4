package com.example.demo.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.example.demo.DAO.UserRepository;
import com.example.demo.Model.User;

@Controller
@RequestMapping("/user")
public class maincontroller {
    @Autowired
    com.example.demo.DAO.UserRepository repo;

    @GetMapping("/index")
    public String index(Model model) {
        // Lấy danh sách từ database và đẩy lên table [cite: 6]
        model.addAttribute("items", repo.findAll());
        return "index"; // Phải khớp với tên file user.jsp
    }

    @PostMapping("/create")
    public String create(@ModelAttribute("user") User item) {
        repo.save(item); // Lưu user mới vào db [cite: 6]
        return "redirect:/user/index";
    }
    @GetMapping("/edit")
    public String edit(@RequestParam("id") String id, Model model) {
        // Tìm user theo id, nếu không thấy trả về đối tượng mới để tránh lỗi form
        User item = repo.findById(id).get(); 
        model.addAttribute("user", item); // Đẩy thông tin user vào form 
        
        // Lấy lại danh sách để hiển thị table bên dưới
        model.addAttribute("items", repo.findAll()); 
        return "index"; // Trả về lại trang index.jsp
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") String id) {
        repo.deleteById(id); // Xóa user [cite: 7]
        return "redirect:/user/index";
    }
}