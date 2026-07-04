//
//  Verse.swift
//  AnakDomba
//
//  Created by Joshua Valentine Manik on 17/04/26.
//

import Foundation

struct Verse: Identifiable, Equatable {
    let id = UUID()
    let reference: String
    let prompt: String
    
    init(reference: String, prompt: String = "Bacalah bagian ini perlahan, lalu perhatikan kata atau gambaran yang paling menenangkan hatimu hari ini.") {
        self.reference = reference
        self.prompt = prompt
    }
}
