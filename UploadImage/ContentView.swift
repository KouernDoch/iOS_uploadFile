//
//  ContentView.swift
//  UploadImage
//
//  Created by HRD on 9/14/25.
//

import SwiftUI
import PhotosUI

struct ContentView: View {
    @State private var avatarImage : UIImage?
    @State private var photosPickerItem : PhotosPickerItem?
    var body: some View {
        VStack {
            HStack(spacing: 20){
                PhotosPicker(selection: $photosPickerItem, matching: .images){
                    Image(uiImage: (avatarImage ?? UIImage(systemName: "person.fill")!))
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 90,height: 90)
                        .clipShape(.circle)
                }
                
                
                VStack(alignment:.leading){
                    Text("Kouern Doch")
                        .font(.largeTitle.bold())
                    Text("iOS Developer")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
            }
            Spacer()
        }
        .padding(30)
        .onChange(of: photosPickerItem) { _, _ in
            Task{
                if let photosPickerItem, let data = try? await photosPickerItem.loadTransferable(type: Data.self){
                    if let image = UIImage(data: data){
                        avatarImage = image
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
