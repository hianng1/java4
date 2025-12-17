package com.example.demo.DAO;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.example.demo.Model.User;

public interface UserRepository extends JpaRepository<User, String> {
    // Tìm kiếm user mà tên chứa từ khóa (không phân biệt hoa thường tùy config db)
    List<User> findByFullnameContaining(String fullname);
}