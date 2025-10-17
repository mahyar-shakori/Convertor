//
//  DIContainer.swift
//  Convertor
//
//  Created by Mahyar on 12/10/2025.
//

import Foundation

final class DIContainer: @unchecked Sendable {
    static let shared = DIContainer()
    
    private var globalFactories: [String: () -> Any] = [:]
    private var globalInstances: [String: Any] = [:]
    
    private var scopedFactories: [Scope: [String: () -> Any]] = [:]
    private var scopedInstances: [Scope: [String: Any]] = [:]
    
    private init() {}
}

extension DIContainer {
    func register<T>(_ type: T.Type, scope: Scope = .global, factory: @escaping () -> T) {
        let key = String(describing: type)
        switch scope {
        case .global:
            globalFactories[key] = factory
        default:
            scopedFactories[scope, default: [:]][key] = factory
        }
    }
    
    func register<T>(scope: Scope = .global, factory: @escaping () -> T) {
        register(T.self, scope: scope, factory: factory)
    }
    
    func resolve<T>(_ type: T.Type = T.self, scope: Scope = .global) throws -> T {
        let key = String(describing: type)
        
        switch scope {
        case .global:
            if let instance = globalInstances[key] as? T {
                return instance
            }
            guard let factory = globalFactories[key] else {
                throw DIContainerError.factoryNotFound(key: key, scope: scope)
            }
            let instance = factory()
            guard let typed = instance as? T else {
                throw DIContainerError.instanceTypeMismatch(key: key, scope: scope)
            }
            globalInstances[key] = typed
            return typed
            
        default:
            if let instance = scopedInstances[scope]?[key] as? T {
                return instance
            }
            guard let factory = scopedFactories[scope]?[key] else {
                throw DIContainerError.factoryNotFound(key: key, scope: scope)
            }
            let instance = factory()
            guard let typed = instance as? T else {
                throw DIContainerError.instanceTypeMismatch(key: key, scope: scope)
            }
            scopedInstances[scope, default: [:]][key] = typed
            return typed
        }
    }
    
    func resolve<T>(scope: Scope = .global) throws -> T {
        try resolve(T.self, scope: scope)
    }
    
    func resolveOptional<T>(_ type: T.Type = T.self, scope: Scope = .global, fallback: @autoclosure () -> T) -> T {
        (try? resolve(type, scope: scope)) ?? fallback()
    }
    
    func resolveOptional<T>(scope: Scope = .global, fallback: @autoclosure () -> T) -> T {
        resolveOptional(T.self, scope: scope, fallback: fallback())
    }
    
    func clear(scope: Scope) {
        scopedInstances[scope] = nil
    }
    
    func clearAllScopes() {
        scopedInstances.removeAll()
    }
    
    func clearAll() {
        globalFactories.removeAll()
        globalInstances.removeAll()
        scopedFactories.removeAll()
        scopedInstances.removeAll()
    }
}
