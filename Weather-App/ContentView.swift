//
//  ContentView.swift
//  Weather-App
//
//  Created by Dilan Kavishka Gamage on 2025-10-25.
//

import SwiftUI

struct ContentView: View {
    @State private var isNight = false
    
    var body: some View {
        ZStack {
            BackgroundView(isNight: $isNight)
            
            VStack {
                CityTextView(cityName: "Kandy, Sri Lanka")
                
                MainWeatherStatusView(imgName: isNight ? "moon.stars.fill" : "cloud.sun.fill", temp: isNight ? 21 : 25)
                
                HStack(spacing: 30) {
                    weatherDayView(dayOfTheWeek: "TUE", imageForDay: "cloud.sun.fill", temperature: 21)
                    weatherDayView(dayOfTheWeek: "WED", imageForDay: "cloud.sun.rain.fill", temperature: 20)
                    weatherDayView(dayOfTheWeek: "THU", imageForDay: "cloud.bolt.fill", temperature: 18)
                    weatherDayView(dayOfTheWeek: "FRI", imageForDay: "cloud.bolt.fill", temperature: 18)
                    weatherDayView(dayOfTheWeek: "SAT", imageForDay: "wind.snow", temperature: 24)
//                    VStack {
//                        Text("Wed")
//                        Image(systemName: "cloud.sun.fill")
//                            .renderingMode(.original)
//                            .resizable()
//                            .aspectRatio(contentMode: .fit)
//                            .frame(width: 40, height: 40)
//                        Text("21°C")
//                    }
                }
                Spacer()
                
                Button{
                    isNight.toggle()
                } label: {
                    WeatherButton(title: "Change Day Time", textColor: .blue, backgroundColor: .white)
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}

struct weatherDayView: View {
    var dayOfTheWeek: String
    var imageForDay: String
    var temperature: Int
    
    var body: some View {
        VStack {
            Text(dayOfTheWeek)
            Image(systemName: imageForDay)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)
            Text("\(temperature)°C")
        }
    }
}

struct BackgroundView: View {
    //var topColor: Color
    //var bottomColor: Color
    
    @Binding var isNight: Bool
    
    var body: some View {
        LinearGradient(gradient: Gradient(colors: [isNight ? .black : .blue, isNight ? .gray : Color("LightBlue")]),
                       startPoint: .topLeading, endPoint: .bottomTrailing)
        .edgesIgnoringSafeArea(.all)
    }
}

struct CityTextView: View {
    var cityName: String
    
    var body: some View{
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundColor(.white)
            .padding()
    }
}

struct MainWeatherStatusView: View {
    var imgName: String
    var temp: Int
    
    var body: some View {
        VStack(spacing: 5) {
            Image(systemName: imgName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
            
            Text("\(temp)°C")
                .font(.system(size: 50, weight: .medium))
                .foregroundColor(.white)
        }
        .padding(.bottom, 60)
        
    }
}
