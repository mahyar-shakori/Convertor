// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI
@_spi(Execution) @_spi(Unsafe) import ApolloAPI

extension AppSchema {
  struct LoginMutation: GraphQLMutation {
    static let operationName: String = "Login"
    static let operationDocument: ApolloAPI.OperationDocument = .init(
      definition: .init(
        #"mutation Login($mobile: String!, $password: String!) { login(mobile: $mobile, password: $password) { __typename accessToken refreshToken user { __typename id name mobile email } } }"#
      ))

    public var mobile: String
    public var password: String

    public init(
      mobile: String,
      password: String
    ) {
      self.mobile = mobile
      self.password = password
    }

    @_spi(Unsafe) public var __variables: Variables? { [
      "mobile": mobile,
      "password": password
    ] }

    struct Data: AppSchema.SelectionSet {
      let __data: DataDict
      init(_dataDict: DataDict) { __data = _dataDict }

      static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.Mutation }
      static var __selections: [ApolloAPI.Selection] { [
        .field("login", Login.self, arguments: [
          "mobile": .variable("mobile"),
          "password": .variable("password")
        ]),
      ] }
      static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
        LoginMutation.Data.self
      ] }

      var login: Login { __data["login"] }

      /// Login
      ///
      /// Parent Type: `LoginResponse`
      struct Login: AppSchema.SelectionSet {
        let __data: DataDict
        init(_dataDict: DataDict) { __data = _dataDict }

        static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.LoginResponse }
        static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("accessToken", String.self),
          .field("refreshToken", String.self),
          .field("user", User.self),
        ] }
        static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          LoginMutation.Data.Login.self
        ] }

        var accessToken: String { __data["accessToken"] }
        var refreshToken: String { __data["refreshToken"] }
        var user: User { __data["user"] }

        /// Login.User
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
            LoginMutation.Data.Login.User.self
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