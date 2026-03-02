//
//  AddressView.swift
//  CupcakeCorner
//
//  Created by John Bradshaw on 16/06/2025.
//

import SwiftUI

struct AddressView: View {
    @Bindable var order: Order
    
    init(order: Order) {
        self.order = order
        self.order.loadAddress()
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Name", text: $order.name)
                TextField("Street Address", text: $order.streetAddress)
                TextField("City", text: $order.city)
                TextField("Zip", text: $order.zip)
            }
            
            Section {
                NavigationLink("Check out") {
                    CheckoutView(order: order)
                }
            }
            .disabled(order.hasValidAddress == false)
        }
        .navigationTitle("Delivery details")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            order.saveAddress()
        }
    }
        
}

#Preview {
    AddressView(order: Order())
}
