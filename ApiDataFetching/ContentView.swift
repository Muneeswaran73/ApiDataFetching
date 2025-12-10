//
//  ContentView.swift
//  Task_003
//
//  Created by Sabari Velan on 20/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var items: [Item] = []
    var body: some View {
        NavigationView{
            List(items){
                item in
                HStack{
                    VStack(alignment:  .leading){
                        Text("Name :  \(item.author)")
                            .bold()
                        
                        Text("Width : \(item.width)")
                        Text("Height : \(item.height)")
                    }
                    Spacer()
                    AsyncImage(url: URL(string:  item.download_url)){
                        image in
                        image.resizable().frame(width: 80, height: 80)
                            
                    }
                    placeholder:{
                        ProgressView()
                    }
                }
                .padding()
            }
            .navigationTitle("Items")
            .task{
                await fetchData()
            }
        }
    }
    
    
    func fetchData() async{
        guard let url = URL(string: "https://picsum.photos/v2/list") else
        
            { return }
        
        
        do{
            let(data, _) = try await URLSession.shared.data(from:  url)
            items = try JSONDecoder().decode([Item].self, from: data)
        }
        catch{
            print("Fail to decode  " , error)
        }
    }
}

 
