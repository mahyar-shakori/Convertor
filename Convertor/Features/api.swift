//
//  api.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//


//    func fetchData2() async {
//        let query = AppSchema.GetLoggedUserQuery()
//
//        do {
//            let result = try await Network.shared.apollo?.fetch(
//                query: query,
//                cachePolicy: .fetchIgnoringCacheCompletely
//            )
//
//            if let data = result?.data?.getLoggedUser.user {
//                print("Logged user: \(data.name), \(data.mobile ?? "default value")")
//            }
//            if let errors = result?.errors {
//                print("Errors: \(errors)")
//            }
//        } catch {
//            print("Network error: \(error)")
//        }
//    }
    
//    func fetchData() async {
//        let query = AppSchema.GetLoggedUserQuery()
//
//        do {
//            let ressult = try await Network.shared.apollo?.fetch(query: query)
//            if let data = ressult?.data?.getLoggedUser.user {
//                print("Logged user: \(data.name), \(data.mobile ?? "default value")")
//            }
//            if let errors = ressult?.errors {
//                print("Errors: \(errors)")
//            }
//
//        } catch {
//            print ("Network error: \(error)")
//        }
//    }
//
//    func loginUser() async {
//        let mutation = AppSchema.LoginMutation(mobile: "09301007021", password: "qwe123")
//
//        do {
//            let result = try await Network.shared.apollo?.perform(mutation: mutation)
//            if let data = result?.data?.login {
//                print("AccessToken: \(data.accessToken)")
//                print("User: \(data.user.name)")
//            }
//            if let errors = result?.errors {
//                print("Errors: \(errors)")
//            }
//        } catch {
//            print("Network error: \(error)")
//        }
//    }
//
//    func registerUser(name: String, password: String, mobile: String) async {
//        let mutation = AppSchema.RegisterMutation(name: name, password: password, mobile: mobile)
//
//        do {
//            let result = try await Network.shared.apollo?.perform(mutation: mutation)
//            if let data = result?.data?.signup {
//                print("Register success. Token: \(data.accessToken)")
//                print("New User: \(data.user.name)")
//            }
//            if let errors = result?.errors {
//                print("GraphQL errors: \(errors)")
//            }
//        } catch {
//            print("Network error: \(error)")
//        }
//    }
