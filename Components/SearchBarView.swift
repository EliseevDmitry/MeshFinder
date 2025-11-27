//
//  SearchBarView.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import SwiftUI

//MARK: - View

struct SearchBarView: View {
    @Binding var searchText: String
    var body: some View {
        HStack{
            searchItem
            textBox
        }
        .font(.headline)
        .padding(Const.defaultPadding)
        .background(customBackground)
        .padding(Const.defaultPadding)
    }
}

//MARK: - Constants & Private helpers

extension SearchBarView {
    enum Const {
        static let defaultPadding: CGFloat = 16
        static let searchIcon = "magnifyingglass"
        static let placeholderText = "Search by name or symbol ..."
        static let buttonimage = "xmark.circle.fill"
        static let offsetX: CGFloat = 10
        static let opacityOFF: CGFloat = 0.0
        static let opacityON: CGFloat = 1.0
        static let cornerRadius: CGFloat = 25
        static let fullTextColor = Color.blue
        
    }
    
    private var searchItem: some View {
        Image(systemName: Const.searchIcon)
            .foregroundStyle(
                searchText.isEmpty ? Color(uiColor: .gray) : Const.fullTextColor
            )
    }
    
    private var textBox: some View {
        TextField(Const.placeholderText, text: $searchText)
            .foregroundStyle(Const.fullTextColor)
            .autocorrectionDisabled(true)
            .keyboardType(.default)
            .overlay (
                xmarkButton, alignment: .trailing
            )
    }
    
    private var xmarkButton: some View {
        Image(systemName: Const.buttonimage)
            .padding()
            .offset(x: Const.offsetX)
            .foregroundStyle(Const.fullTextColor)
            .opacity(searchText.isEmpty ? Const.opacityOFF : Const.opacityON)
            .onTapGesture {
                searchText = ""
                UIApplication.shared.endEditing()
            }
    }
    
    private var customBackground: some View {
        RoundedRectangle(cornerRadius: Const.cornerRadius)
            .fill(Color(uiColor: .lightGray))
    }
}


//MARK: - Preview

#Preview {
    SearchBarView(searchText: .constant(""))
}

