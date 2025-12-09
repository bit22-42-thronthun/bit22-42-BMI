//
//  ContentView.swift
//  BMIApp42
//
//  Created by USER922-42 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""
    
    @State var result:Double = 0
    @State var resultText = ""
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        result = w/(hm*hm)
        
        if(result < 18.5){
            resultText = "ผอม"
        }else if (result <= 22.99){
            resultText = "ปกติ"
        }else if (result <= 24.99){
            resultText = "ท้วม"
        }else if (result <= 29.99){
            resultText = "อ้วน"
        }else if (result <= 39.99){
            resultText = "อ้วนมาก"
        }else if (result >= 40){
            resultText = "อ้วนมากๆ"
            
        
        
        }
    }
    
    var body: some View {
        ZStack{
            Color(.blue)
            LinearGradient(colors:[.black,.cyan] , startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack{
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("คำนวณดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                HStack {
                    Text("น้ำหนัก (kg)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกน้ำหนัก", text: $weight)
                        .padding()
                        .background()
                        .cornerRadius(12)
                }
                HStack {
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง", text: $height)
                        .padding()
                        .background()
                        .cornerRadius(12)
                }
                Button(action: {
                    CalBMI()
                }, label: {
                    Text("คำนวณ BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                }).buttonStyle(.borderedProminent)
                    
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resultText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.cyan)
                .cornerRadius(12)
                
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .foregroundStyle(.white)
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("< 18.5          ผอม         +")
                    Text("18.5-22.99      ปกติ         น้อย")
                    Text("23-24.99    ท้วม         +")
                    Text("< 25-29.99   อ้วน         ++")
                    Text("30-39.99               อ้วนมาก         +++")
                    Text(">40          อ้วนมากๆ        ++++")
                        
                }
                .padding()
                .background(.gray)
                .cornerRadius(12)
                .foregroundStyle(.white)
            }.padding()
        }
    }
}

#Preview {
    ContentView()
}
