// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

protocol AppSchema_SelectionSet: ApolloAPI.SelectionSet & ApolloAPI.RootSelectionSet
where Schema == AppSchema.SchemaMetadata {}

protocol AppSchema_InlineFragment: ApolloAPI.SelectionSet & ApolloAPI.InlineFragment
where Schema == AppSchema.SchemaMetadata {}

protocol AppSchema_MutableSelectionSet: ApolloAPI.MutableRootSelectionSet
where Schema == AppSchema.SchemaMetadata {}

protocol AppSchema_MutableInlineFragment: ApolloAPI.MutableSelectionSet & ApolloAPI.InlineFragment
where Schema == AppSchema.SchemaMetadata {}

extension AppSchema {
  typealias SelectionSet = AppSchema_SelectionSet

  typealias InlineFragment = AppSchema_InlineFragment

  typealias MutableSelectionSet = AppSchema_MutableSelectionSet

  typealias MutableInlineFragment = AppSchema_MutableInlineFragment

  enum SchemaMetadata: ApolloAPI.SchemaMetadata {
    static let configuration: any ApolloAPI.SchemaConfiguration.Type = SchemaConfiguration.self

    static func objectType(forTypename typename: String) -> ApolloAPI.Object? {
      switch typename {
      case "LoggedUserResponse": return AppSchema.Objects.LoggedUserResponse
      case "LoginResponse": return AppSchema.Objects.LoginResponse
      case "Mutation": return AppSchema.Objects.Mutation
      case "Query": return AppSchema.Objects.Query
      case "RegisterResponse": return AppSchema.Objects.RegisterResponse
      case "UserDto": return AppSchema.Objects.UserDto
      default: return nil
      }
    }
  }

  enum Objects {}
  enum Interfaces {}
  enum Unions {}

}