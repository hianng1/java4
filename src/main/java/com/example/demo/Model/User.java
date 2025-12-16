package com.example.demo.Model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;

@Data
@Entity
@Table(name = "Users")
public class User {
	@Id
	private String id;
    private String password;
    private String fullname;
    private String email;
    private Boolean admin;
}
