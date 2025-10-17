//
//  DISetup.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

struct DISetup: Sendable {
    static func registerAll() {
        registerGlobalDependencies()
        registerScopedDependencies()
    }
    
    static func registerGlobalDependencies() {
        let container = DIContainer.shared
        
        container.register(LoginRouter.self) {
            LoginRouter()
        }
        
        container.register(MainRouter.self) {
            MainRouter()
        }
        
        container.register(GraphQLFetching.self) {
            GraphQLService()
        }
        
        container.register(GraphQLRepositoryProtocol.self) {
            let service = DIContainer.shared.resolveOptional(GraphQLFetching.self, fallback: GraphQLService())
            return GraphQLRepository(api: service)
        }
    }
    
    static func registerScopedDependencies() {
        DIContainer.shared.register(scope: .feature(.login)) {
            //            APIService(configuration: .init(timeoutInterval: 3)) as APIFetching
        }
    }
}
