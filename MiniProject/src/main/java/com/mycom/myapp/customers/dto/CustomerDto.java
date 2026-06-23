package com.mycom.myapp.customers.dto;

// DTO : Data Transfer Object  <= Model 의 기본 객체 ( 특정 엔티티와 매핑 )
// customer 테이블 매핑
public class CustomerDto {
    private int custId;
    private String name;
    private String email;
    private String password;
    private String address;
    private String phone;

    public CustomerDto() {}

	public CustomerDto(int custId, String name, String email, String password, String address, String phone) {
		super();
		this.custId = custId;
		this.name = name;
		this.email = email;
		this.password = password;
		this.address = address;
		this.phone = phone;
	}

	public int getCustId() {
		return custId;
	}

	public void setCustId(int custId) {
		this.custId = custId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	@Override
	public String toString() {
		return "CustomerDto [custId=" + custId + ", name=" + name + ", email=" + email + ", password=" + password
				+ ", address=" + address + ", phone=" + phone + "]";
	}

}
