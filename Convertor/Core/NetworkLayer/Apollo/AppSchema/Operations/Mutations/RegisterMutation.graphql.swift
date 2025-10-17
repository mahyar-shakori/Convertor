// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI
@_spi(Execution) @_spi(Unsafe) import ApolloAPI

extension AppSchema {
  struct RegisterMutation: GraphQLMutation {
    static let operationName: String = "Register"
    static let operationDocument: ApolloAPI.OperationDocument = .init(
      definition: .init(
        #"mutation Register($name: String!, $password: String!, $mobile: String!) { signup(name: $name, password: $password, mobile: $mobile) { __typename accessToken refreshToken user { __typename id name mobile email } } }"#
      ))

    public var name: String
    public var password: String
    public var mobile: String

    public init(
      name: String,
      password: String,
      mobile: String
    ) {
      self.name = name
      self.password = password
      self.mobile = mobile
    }

    @_spi(Unsafe) public var __variables: Variables? { [
      "name": name,
      "password": password,
      "mobile": mobile
    ] }

    struct Data: AppSchema.SelectionSet {
      let __data: DataDict
      init(_dataDict: DataDict) { __data = _dataDict }

      static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.Mutation }
      static var __selections: [ApolloAPI.Selection] { [
        .field("signup", Signup.self, arguments: [
          "name": .variable("name"),
          "password": .variable("password"),
          "mobile": .variable("mobile")
        ]),
      ] }
      static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
        RegisterMutation.Data.self
      ] }

      var signup: Signup { __data["signup"] }

      /// Signup
      ///
      /// Parent Type: `RegisterResponse`
      struct Signup: AppSchema.SelectionSet {
        let __data: DataDict
        init(_dataDict: DataDict) { __data = _dataDict }

        static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.RegisterResponse }
        static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("accessToken", String.self),
          .field("refreshToken", String.self),
          .field("user", User.self),
        ] }
        static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          RegisterMutation.Data.Signup.self
        ] }

        var accessToken: String { __data["accessToken"] }
        var refreshToken: String { __data["refreshToken"] }
        var user: User { __data["user"] }

        /// Signup.User
        ///
        /// Parent Type: `UserDto`
        struct User: AppSchema.SelectionSet {
          let __data: DataDict
          init(_dataDict: DataDict) { __data = _dataDict }

          static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.UserDto }
          static var __selections: [ApolloAPI.Selection] { [
            .field("__typename", String.self),
            .field("id", AppSchema.ID.self),
            .field("name", String.self),
            .field("mobile", String?.self),
            .field("email", String?.self),
          ] }
          static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
            RegisterMutation.Data.Signup.User.self
          ] }

          var id: AppSchema.ID { __data["id"] }
          var name: String { __data["name"] }
          var mobile: String? { __data["mobile"] }
          var email: String? { __data["email"] }
        }
      }
    }
  }

}