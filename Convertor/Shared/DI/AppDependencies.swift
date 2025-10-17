//
//  AppDependencies.swift
//  Convertor
//
//  Created by Mahyar on 13/10/2025.
//

enum AppDependencies {
    
    private static var container: DIContainer { DIContainer.shared }
    
    static var loginRouter: LoginRouter {
        container.resolveOptional(
            LoginRouter.self,
            fallback: LoginRouter()
        )
    }

    static var mainRouter: MainRouter {
        container.resolveOptional(
            MainRouter.self,
            fallback: MainRouter()
        )
    }

    static var graphQLService: GraphQLFetching {
        container.resolveOptional(
            GraphQLFetching.self,
            fallback: GraphQLService()
        )
    }
    
    static var graphQLRepository: GraphQLRepositoryProtocol {
        container.resolveOptional(
            GraphQLRepositoryProtocol.self,
            fallback: GraphQLRepository(api: graphQLService)
        )
    }
}
