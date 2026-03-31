//
//  signuppage.swift
//  clothing_sence_app
//
//  Created by CDMI on 06/03/26.
//

import SwiftUI

struct signuppage: View {
    @State var fullName : String = ""
    @State var email : String = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var confirmPassword = ""
    @State private var showconfirmPassword = false
    @State private var showAlert = false
    @State private var gologin = false
    
    
    var body: some View {
        NavigationStack{
            Image("background")
                .resizable()
                .ignoresSafeArea()
                .overlay{
                    VStack{
                        HStack{
                            Text("Creat New")
                                .foregroundColor(.white)
                                .font(.system(size: 35))
                                .padding(.leading, 20)
                            Spacer()
                        }
                        HStack{
                            Text("Account")
                                .foregroundColor(.orange)
                                .font(.system(size: 25))
                                .padding(.leading, 20)
                                .padding(.bottom, 15)
                            Spacer()
                        }
                        HStack{
                            Text("Hello, Welcome back to our account!")
                                .foregroundColor(.gray)
                                .font(.system(size: 15))
                                .padding(.leading, 20)
                            Spacer()
                        }
                        HStack{
                            Text("Name")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                                .padding(.leading, 20)
                                .padding(.top, 20)
                            Spacer()
                        }
                        TextField("Enter Name", text: $fullName)
                            .bold()
                            .padding([.top, .bottom, .trailing], 50)
                            .padding(.leading, 15)
                            .background(Color(red: 0.173, green: 0.173, blue: 0.173))
                            .foregroundColor(.white)
                            .frame(width: 395,height: 60)
                            .cornerRadius(10)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                        HStack{
                            Text("Email")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                                .padding(.leading, 20)
                                .padding(.top, 20)
                            Spacer()
                        }
                        TextField("Enter Email", text: $email)
                            .bold()
                            .padding([.top, .bottom, .trailing], 50)
                            .padding(.leading, 15)
                            .background(Color(red: 0.173, green: 0.173, blue: 0.173))
                            .foregroundColor(.white)
                            .frame(width: 395,height: 60)
                            .cornerRadius(10)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                        HStack{
                            Text("password")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                                .padding(.leading, 20)
                                .padding(.top, 20)
                            Spacer()
                        }
                        HStack {
                            if showPassword {
                                TextField("Password", text: $password)
                            } else {
                                SecureField("Password", text: $password)
                            }
                            Button {
                                showPassword.toggle()
                            } label: {
                                Image(systemName: showPassword ? "eye" : "eye.slash")
                            }
                        }
                        .bold()
                        .padding([.top, .bottom, .trailing], 20)
                        .padding(.leading, 15.0)
                        .background(Color(red: 0.173, green: 0.173, blue: 0.173))
                        .foregroundColor(.white)
                        .frame(width: 395,height: 60)
                        .cornerRadius(10)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        HStack{
                            Text("Conform Password")
                                .foregroundColor(.white)
                                .font(.system(size: 15))
                                .padding(.leading, 20)
                                .padding(.top, 20)
                            Spacer()
                        }
                        HStack {
                            if showconfirmPassword {
                                TextField("Enter Conform Password", text: $confirmPassword)
                            } else {
                                SecureField("Enter Conform Password", text: $confirmPassword)
                            }
                            
                            Button {
                                showconfirmPassword.toggle()
                            } label: {
                                Image(systemName: showconfirmPassword ? "eye" : "eye.slash")
                            }
                            
                        }
                        .bold()
                        .padding([.top, .bottom, .trailing], 20)
                        .padding(.leading, 15)
                        .background(Color(red: 0.173, green: 0.173, blue: 0.173))
                        .foregroundColor(.white)
                        .frame(width: 395,height: 60)
                        .cornerRadius(10)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        
                        Button(action: {
                            if fullName.isEmpty{
                                showAlert = true
                            }else{
                                if email.isEmpty{
                                    showAlert = true
                                }else{
                                    if password.isEmpty{
                                        showAlert = true
                                    }else{
                                        if confirmPassword.isEmpty{
                                            showAlert = true
                                        }else{
                                            if password == confirmPassword{
//                                                let details = Detail(name: fullName, email: email, password: password, confirmPassword: confirmPassword)
                                                gologin = true
                                            }else{
                                                showAlert = true
                                            }
                                        }
                                    }
                                }
                            }
                            
                         
                            
                            
                        }) {
                            Text("Sign Up")
                        }
                        .frame(width: 400 , height: 70)
                        .background(.white)
                        .cornerRadius(40)
                        .padding(.top, 20)
                        .font(.system(size: 25))
                        .foregroundColor(.black)
                        .alert("Something was wrong .\n pless fill right details", isPresented: $showAlert) {
                            Button("Ok", role: .cancel) { }
                        }
                        Image("partition")
                            .padding(.vertical, 50.0)
                        
                        HStack{
                            
                            Text("Already have an account?")
                                .foregroundColor(.gray)
                            Button(action:{
                                gologin = true
                            })
                            {
                                Text("login.")
                            }
                                .foregroundColor(.orange)
                        }
                        
                        Spacer()
                    }
                   
                }
        }
        .navigationDestination(isPresented: $gologin) {
                loginpage()
            }
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    signuppage()
}
