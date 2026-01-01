//
//  ContentView.swift
//  Tic Tac Toe
//
//  Created by Vivek Gangani on 18/12/25.
//

import SwiftUI

struct ContentView: View {
    
    
    @State private var board = Array(repeating: "", count: 9)
    @State private var currentPlayer = "X"
    @State private var statusText = "Player X Turn"
    @State private var gameOver = false
    
    
    private let columns = Array(repeating: GridItem(.flexible()), count: 3)
    
    
    private let winningPatterns = [
        [0,1,2], [3,4,5], [6,7,8],
        [0,3,6], [1,4,7], [2,5,8],
        [0,4,8], [2,4,6]
    ]
    
    var body: some View {
        ZStack
        {
            LinearGradient(colors: [.cyan.opacity(0.10), .cyan.opacity(0.10)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                
                Text("Tic Tac Toe")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                
                
                
                LazyVGrid(columns: columns, spacing: 15) {
                    ForEach(0..<9) { index in
                        Button {
                            cellTapped(index)
                        } label: {
                            Text(board[index])
                                .font(.system(size: 48, weight: .bold))
                                .frame(width: 90, height: 90)
                                .background(Color.blue.opacity(0.15))
                                .cornerRadius(12)
                        }
                        .disabled(board[index] != "" || gameOver)
                    }
                }
                Text(statusText)
                    .font(.title2)
                
                
                Button("Restart Game") {
                    resetGame()
                }
                .font(.title3)
                .padding(.horizontal, 30)
                .padding(.vertical, 10)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .padding()
        }
    }
        
        //main logic of game
    
        private func cellTapped(_ index: Int) {
            board[index] = currentPlayer
            
            if let winner = checkWinner() {
                statusText = "🎉 Player \(winner) Wins!"
                gameOver = true
            } else if !board.contains("") {
                statusText = "🤝 It's a Draw"
                gameOver = true
            } else {
                currentPlayer = (currentPlayer == "X") ? "O" : "X"
                statusText = "Player \(currentPlayer) Turn"
            }
        }
    
        
        private func checkWinner() -> String? {
            for pattern in winningPatterns {
                let a = pattern[0]
                let b = pattern[1]
                let c = pattern[2]
                
                if board[a] != "" &&
                    board[a] == board[b] &&
                    board[b] == board[c] {
                    return board[a]
                }
            }
            return nil
        }
        
        private func resetGame() {
            board = Array(repeating: "", count: 9)
            currentPlayer = "X"
            statusText = "Player X Turn"
            gameOver = false
        }
    }

#Preview {
    ContentView()
}
