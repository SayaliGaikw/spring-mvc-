package com.nt;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginController {

	@RequestMapping("/login-form")
	public String loginForm() {
		return"login";
	}
	
	@RequestMapping("/login")
	public String login(HttpSession session,@RequestParam String name ,@RequestParam String password,Model model) {
		if(name.equals(password)) {
			session.setAttribute("user", name);
			return"home";
		}
		else {
			model.addAttribute("errormsg","Invalid credentials");
			return"login";
		}
	}
	
	
	}

