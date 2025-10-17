// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI
@_spi(Execution) @_spi(Unsafe) import ApolloAPI

extension AppSchema {
  struct GetLoggedUserQuery: GraphQLQuery {
    static let operationName: String = "GetLoggedUser"
    static let operationDocument: ApolloAPI.OperationDocument = .init(
      definition: .init(
        #"query GetLoggedUser { getLoggedUser { __typename user { __typename id name mobile email photo_uri } } }"#
      ))

    public init() {}

    struct Data: AppSchema.SelectionSet {
      let __data: DataDict
      init(_dataDict: DataDict) { __data = _dataDict }

      static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.Query }
      static var __selections: [ApolloAPI.Selection] { [
        .field("getLoggedUser", GetLoggedUser.self),
      ] }
      static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
        GetLoggedUserQuery.Data.self
      ] }

      var getLoggedUser: GetLoggedUser { __data["getLoggedUser"] }

      /// GetLoggedUser
      ///
      /// Parent Type: `LoggedUserResponse`
      struct GetLoggedUser: AppSchema.SelectionSet {
        let __data: DataDict
        init(_dataDict: DataDict) { __data = _dataDict }

        static var __parentType: any ApolloAPI.ParentType { AppSchema.Objects.LoggedUserResponse }
        static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("user", User.self),
        ] }
        static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          GetLoggedUserQuery.Data.GetLoggedUser.self
        ] }

        var user: User { __data["user"] }

        /// GetLoggedUser.User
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
            .field("photo_uri", String?.self),
          ] }
          static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
            GetLoggedUserQuery.Data.GetLoggedUser.User.self
          ] }

          var id: AppSchema.ID { __data["id"] }
          var name: String { __data["name"] }
          var mobile: String? { __data["mobile"] }
          var email: String? { __data["email"] }
          var photo_uri: String? { __data["photo_uri"] }
        }
      }
    }
  }

}