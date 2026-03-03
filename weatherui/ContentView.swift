//
//  ContentView.swift
//  weatherui
//
//  Created by Sindhu's iPad on 3/2/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            HStack{
                Text("   9:14")
                Spacer()
                Image(systemName: "cellularbars")
                Image(systemName: "wifi")
                Image(systemName: "battery.100percent")
            }
            .padding(.top,20)
            .padding(.horizontal, 30)
            .foregroundStyle(Color(.white))
            
            
            Text("Chapel Thrill")
                .font(Font.largeTitle.bold())
                .padding(.top, 40)
                .foregroundStyle(Color(.white))
            
            Text("   89°")
                .font(.system(size:70))
                .foregroundStyle(Color(.white))
                .fontWeight(.light)
            
            Text("  Sunny")
                .font(.system(size:25))
                .foregroundStyle(Color(.white.opacity(0.70)))
            Text("   H:17° L:89°")
                .foregroundStyle(Color(.white))
                .font(.system(size:25))
                .padding(.bottom, 20)
            
            HourlyForecastView()
            Spacer()
            WeeklyForecast()
            
            
        }
        
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [.blue.opacity(0.9), .indigo.opacity(0.5),.pink.opacity(0.4)]),
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .ignoresSafeArea()
    }
}



struct HourlyForecastView: View{
    
    var body: some View {
        HStack{
            
            Hour(hour: "Now", temperature: 24, icon: "sun.max.fill", iconColor: .yellow)
            Hour(hour: "2 PM", temperature: 22, icon: "sun.max.fill", iconColor: .yellow)
            Hour(hour: "3 PM", temperature: 20, icon: "cloud.rain.fill",iconColor: .white)
            Hour(hour: "3 PM", temperature: 20, icon: "cloud.rain.fill",iconColor: .white)
            Hour(hour: "3 PM", temperature: 20, icon: "cloud.rain.fill",iconColor: .white)
            Hour(hour: "3 PM", temperature: 20, icon: "cloud.rain.fill",iconColor: .white)

        }
        
        
        .background(.blue.opacity(0.2))
        .cornerRadius(15)
        .padding(.horizontal, 20)

    }
        
}

struct Hour: View {
    var hour: String
    var temperature: Int
    var icon: String
    var iconColor : Color
    
    var body: some View {
        VStack(spacing: 13) {
            Text(hour)
                .font(.system(size:18))

            

            Image(systemName: icon)
                .foregroundColor(iconColor)
                .font(.system(size:20))


            Text("\(temperature)°C")
                .font(.system(size:18))

        }
        
        .padding(.vertical, 20)
        .frame(width: 55)
        .foregroundStyle(Color(.white))


    }
    
}

struct Day: View {
    var Day: String
    var icon: String
    var iconColor : Color
    var temperatureHigh: Int
    var temperatureLow: Int
    
    var body: some View {
        HStack(alignment: .top, spacing: 20) {
            Text(Day)
                .frame(width: 100, alignment: .leading)
                .font(.system(size: 18)).bold()


            
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .font(.system(size:20))
            
            Text("\(temperatureLow)°C")
                .frame(width: 50, alignment: .trailing)

            
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.black.opacity(0.3))
                    .frame(height: 6)
                    .padding(.top,6)

                
                Capsule()
                    .fill(Color.blue)
                    .frame(width: max(CGFloat(temperatureHigh - temperatureLow) * 5, 25), height: 6)
                    .padding(.top,6)

                
            }
            .frame(width: 40)
            
            Text("\(temperatureHigh)°C")
                .frame(width: 40, alignment: .trailing)
            
        }
        .padding(8)
        .foregroundStyle(Color(.white.opacity(0.95)))
        
        }
    }

struct WeeklyForecast: View {
    var body: some View {
        
        VStack(){
            Day(Day: "Today", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            Day(Day: "Monday", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            Day(Day: "Tuesday", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            Day(Day: "Wednesday", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            Day(Day: "Thursday", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            Day(Day: "Friday", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            Day(Day: "Saturday", icon: "sun.max.fill", iconColor: .yellow, temperatureHigh: 40, temperatureLow: 49)
                .padding(5)

            
        }
        
        .background(.blue.opacity(0.2))
        .cornerRadius(15)
        .padding(.horizontal, 10)

        
    }

        }
    

        
        


#Preview {
    ContentView()
}
