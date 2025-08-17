//
//  ContentView.swift
//  20250817
//
//  Created by Ting yun Hsiao on 2025/8/17.
//

import SwiftUI
import AVFAudio

struct ContentView: View {
    let synthesizer = AVSpeechSynthesizer()
    
    var body: some View {
        ZStack {
            Image(.hbd)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            ScrollView{
                Text("各國的生日快樂")
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .foregroundStyle(Color("b"))
                    .shadow(color: .black.opacity(120), radius: 7, y:0)
                
                VStack {
                    HBD(countary: "臺灣", text: "生日快樂", image:"台", language: "zh-TW")
                    HBD(countary: "日本", text: "お誕生日おめでとう", image: "日", language: "ja-JP")
                    HBD(countary: "香港", text: "生日快樂", image: "hk", language: "zh-HK")
                    HBD(countary: "韓國", text: "생일축하해요", image: "韓", language: "ko-KR")
                    HBD(countary: "沙烏地阿拉伯", text: "عيد ميلاد سعيد", image: "阿拉伯", language: "ar-SA")
                    HBD(countary: "泰國", text: "สุขสันต์วันเกิด", image: "泰", language: "th-TH")
                    HBD(countary: "美國", text: "Happy Birthday", image: "美", language: "en-US")
                    HBD(countary: "丹麥", text: "Tillykke med fødselsdagen", image: "丹", language: "da-DK")
                }
                .padding()
            }
        }
    }
}
struct HBD:View {
    let countary:String
    let text:String
    let image:String
    let language:String
    let synthesizer = AVSpeechSynthesizer()
    var body: some View {
        Button {
            let utterance = AVSpeechUtterance(string:text)
            utterance.voice =
            AVSpeechSynthesisVoice(language: language)
            synthesizer.speak(utterance)
        } label: {
            VStack {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                Text(countary)
                    .font(.title)
                    .foregroundStyle(.indigo)
                    .shadow(color: .brown.opacity(120), radius: 7, y:0)
                    .fontWeight(.heavy)
                
                Text(text)
                    .foregroundStyle(Color("c"))
                    .font(.title2)
                    .shadow(color: .black.opacity(120), radius: 7, y:0)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
