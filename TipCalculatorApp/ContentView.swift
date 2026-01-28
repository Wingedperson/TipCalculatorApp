//
//  ContentView.swift
//  TipCalculatorApp
//
//  Created by woodsj on 1/27/26.
//
import SwiftUI

struct ContentView: View {
    @State private var billAmount: Double = 100.0
    @State private var tipPercentage: Double = 15.0
    @State private var numberOfPeople: Double = 2.0
    @State private var showResults: Bool = false
    
    private var tipAmount: Double {
        billAmount * (tipPercentage / 100)
    }
    
    private var totalAmount: Double {
        billAmount + tipAmount
    }
    
    private var amountPerPerson: Double {
        totalAmount / numberOfPeople
    }
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Tip Calculator")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            Spacer()
            
            VStack {
                Text("Bill Amount:")
                    .font(.headline)
                Text("\(billAmount, format: .currency(code: "USD"))")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.green)
                
                Slider(value: $billAmount, in: 0...500, step: 1)
                    .padding(.horizontal)
            }
            .padding()
            
            VStack {
                Text("Tip Percentage:")
                    .font(.headline)
                Text("\(Int(tipPercentage))%")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.orange)
                
                Slider(value: $tipPercentage, in: 0...30, step: 1)
                    .padding(.horizontal)
            }
            .padding()
            
            VStack {
                Text("Number of People:")
                    .font(.headline)
                Text("\(Int(numberOfPeople))")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.purple)
                
                Slider(value: $numberOfPeople, in: 1...20, step: 1)
                    .padding(.horizontal)
            }
            .padding()
            
            Spacer()
            
            if showResults {
                VStack(spacing: 15) {
                    Text("Calculation Results")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Tip Amount: \(tipAmount, format: .currency(code: "USD"))")
                    Text("Total Amount: \(totalAmount, format: .currency(code: "USD"))")
                    Text("Amount Per Person: \(amountPerPerson, format: .currency(code: "USD"))")
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(15)
                .shadow(radius: 5)
                .padding(.horizontal)
            }
            
            Spacer()
            
            Button(showResults ? "Hide Results" : "Calculate") {
                showResults.toggle()
            }
            .font(.headline)
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(showResults ? Color.red : Color.blue)
            .cornerRadius(15)
            .shadow(radius: 5)
            .padding(.horizontal, 40)
            .padding(.bottom, 30)
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
