//
//  loginpage.swift
//  clothing_sence_app
//
//  Created by CDMI on 07/03/26.
//

import SwiftUI

struct loginpage: View {
    @State var email : String = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showAlert = false
    @State private var wrongAlert = false
    @State private var goHome = false
    @State private var gosighup = false
//    @State private var rightDetails : Detail? = nil
//    @State private var Details : [Detail] = []
    var body: some View {
        NavigationStack{
            Image("background")
                .resizable()
                .ignoresSafeArea()
                .overlay{
                    VStack{
                        HStack{
                            (
                                Text("Log ")
                                    .foregroundColor(.white)
                                +
                                Text("in")
                                    .foregroundColor(.orange)
                            )
                           
                                .font(.system(size: 35))
                                .padding(.leading, 20)
                            Spacer()
                        }
                        
                        HStack{
                            Text("Hello, Welcome back to our account!")
                                .foregroundColor(.gray)
                                .font(.system(size: 15))
                                .padding(.leading, 20)
                            Spacer()
                        }
                        .padding(.top , 10)
                        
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
                        
                        
                        Button(action: {
                            
                            if email.isEmpty{
                                showAlert = true
                            }else{
                                if password.isEmpty{
                                    showAlert = true
                                }else{
                                    goHome = true
                                }
                            }
                            
                        }) {
                            Text("Login")
                        }
                        .frame(width: 400 , height: 70)
                        .background(.white)
                        .cornerRadius(40)
                        .padding(.top, 20)
                        .font(.system(size: 25))
                        .foregroundColor(.black)
                        .alert("Some details is empty.\n pless fill this", isPresented: $showAlert) {
                            Button("Ok", role: .cancel) { }
                        }
                        .alert("details gone wrong", isPresented: $wrongAlert) {
                        Button("Ok", role: .cancel) { }
                        }
                        Image("partition")
                            .padding(.top, 50)
                            .padding(.bottom, 30)
                        
                        HStack(spacing:25){
                            Button(action: {
                                
                            }) {
                                Image("facebook")
                            }
                            Button(action: {
                                
                            }) {
                                Image("google")
                            }
                            Button(action: {
                                
                            }) {
                                Image("apple")
                            }
                            Button(action: {
                                
                            }) {
                                Image("snap")
                            }
                        }
                        .padding(.bottom, 70)
                        
                        HStack{
                            Text("Already have an account? ")
                                .foregroundColor(.gray)
                            
                            Button(action:{
                                gosighup = true
                            })
                            {
                                Text("Sign Up.")
                                    .foregroundColor(.orange)
                            }
                        }
                        
                        Spacer()
                    }
                   
                }
                .navigationDestination(isPresented: $goHome) {
                    HomePage()
                }
                .navigationDestination(isPresented: $gosighup) {
                    signuppage()
                }
        }
       
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    loginpage()
}
