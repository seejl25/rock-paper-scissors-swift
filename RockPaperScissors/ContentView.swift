//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by See Jun Long on 10/8/25.
//

import SwiftUI

struct ContentView: View {
    let moves = ["Rock", "Paper", "Scissors"]
    
    @State private var appChoice = Int.random(in: 0...2)
    @State private var shouldWin = Bool.random()
    @State private var userScore = 0
    @State private var scoreTitle = ""
    @State private var showResult = false
    @State private var numRounds = 1
    @State private var endGame = false
    
    var body: some View {
        if shouldWin {
            VStack {
                Spacer()
                
                HStack(spacing: 70) {
                    Text("\(numRounds) of 10 rounds")
                    Text("Player score: \(userScore)")
                }
                
                Spacer()
                
                VStack {
                    Text("App choice: ") + Text("\(moves[appChoice])")
                        .font(.title.weight(.heavy))
                        .foregroundStyle(.red)
                    Text("You need to: ") + Text("Win")
                        .font(.title.weight(.heavy))
                        .foregroundStyle(.red)
                }
                .frame(maxWidth: 300)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                HStack(spacing:15) {
                    Button {
                        rockTapped()
                    } label: {
                        Text("🪨")
                            .padding(.vertical, 10)
                            .padding(.horizontal, 30)
                            .font(.system(size: 50))
                    }
                    .foregroundStyle(.blue)
                    .background(.white)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                    
                    Button {
                        paperTapped()
                    } label: {
                        Text("📃")
                            .padding(.vertical, 10)
                            .padding(.horizontal, 30)
                            .font(.system(size: 50))
                    }
                    .foregroundStyle(.blue)
                    .background(.white)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                    
                    Button {
                        scissorsTapped()
                    } label: {
                        Text("✂️")
                            .padding(.vertical, 10)
                            .padding(.horizontal, 30)
                            .font(.system(size: 50))
                    }
                    .foregroundStyle(.blue)
                    .background(.white)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                }
                
                Spacer()
                Spacer()
                
                .alert(scoreTitle, isPresented: $showResult) {
                    Button("Continue", action: nextRound)
                } message: {
                    Text("Your current score is: \(userScore)")
                }
                .alert("End of game", isPresented: $endGame) {
                    Button("New Game", action: newGame)
                } message: {
                    Text("Final score: \(userScore)")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.blue.gradient)
            .ignoresSafeArea()
            
        } else {
            VStack {
                Spacer()
                
                HStack(spacing: 70) {
                    Text("\(numRounds) of 10 rounds")
                    Text("Player score: \(userScore)")
                }
                
                Spacer()
                
                VStack {
                    Text("App choice: ") + Text("\(moves[appChoice])")
                        .font(.title.weight(.heavy))
                        .foregroundStyle(.red)
                    Text("You need to: ") + Text("Lose")
                        .font(.title.weight(.heavy))
                        .foregroundStyle(.red)
                }
                .frame(maxWidth: 300)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                HStack(spacing:15) {
                    Button {
                        rockTapped()
                    } label: {
                        Text("🪨")
                            .padding(.vertical, 10)
                            .padding(.horizontal, 30)
                            .font(.system(size: 50))
                    }
                    .foregroundStyle(.blue)
                    .background(.white)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                    
                    Button {
                        paperTapped()
                    } label: {
                        Text("📃")
                            .padding(.vertical, 10)
                            .padding(.horizontal, 30)
                            .font(.system(size: 50))
                    }
                    .foregroundStyle(.blue)
                    .background(.white)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                    
                    Button {
                        scissorsTapped()
                    } label: {
                        Text("✂️")
                            .padding(.vertical, 10)
                            .padding(.horizontal, 30)
                            .font(.system(size: 50))
                    }
                    .foregroundStyle(.blue)
                    .background(.white)
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                }
                
                Spacer()
                Spacer()
                
                .alert(scoreTitle, isPresented: $showResult) {
                    Button("Continue", action: nextRound)
                } message: {
                    Text("Your current score is: \(userScore)")
                }
                .alert("End of game", isPresented: $endGame) {
                    Button("New Game", action: newGame)
                } message: {
                    Text("Final score: \(userScore)")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.blue.gradient)
            .ignoresSafeArea()
        }
            
    }
    
    func rockTapped() {
        if shouldWin && appChoice == 2 {
            userScore += 1
            scoreTitle = "You win!"
        } else if shouldWin && appChoice != 2 {
            scoreTitle = "Oops! Rock does not win \(moves[appChoice])"
        } else if !shouldWin && appChoice == 1 {
            userScore += 1
            scoreTitle = "You win!"
        } else if !shouldWin && appChoice == 2 {
            scoreTitle = "Oops! Rock beats \(moves[appChoice])"
        } else {
            scoreTitle = "Oops! That's a draw!"
        }
        showResult = true
    }
    
    func paperTapped() {
        if shouldWin && appChoice == 0 {
            userScore += 1
            scoreTitle = "You win!"
        } else if shouldWin && appChoice != 0 {
            scoreTitle = "Oops! Paper does not win \(moves[appChoice])"
        } else if !shouldWin && appChoice == 2 {
            userScore += 1
            scoreTitle = "You win!"
        } else if !shouldWin && appChoice == 0 {
            scoreTitle = "Oops! Paper beats \(moves[appChoice])"
        } else {
            scoreTitle = "Oops! That's a draw!"
        }
        showResult = true
    }
    
    func scissorsTapped() {
        if shouldWin && appChoice == 1 {
            userScore += 1
            scoreTitle = "You win!"
        } else if shouldWin && appChoice != 1 {
            scoreTitle = "Oops! Scissors does not win \(moves[appChoice])"
        } else if !shouldWin && appChoice == 0 {
            userScore += 1
            scoreTitle = "You win!"
        } else if !shouldWin && appChoice == 1 {
            scoreTitle = "Oops! Scissors beats \(moves[appChoice])"
        } else {
            scoreTitle = "Oops! That's a draw!"
        }
        showResult = true
    }
    
    func nextRound() {
        if numRounds == 10{
            endGame = true
        } else {
            appChoice = Int.random(in: 0...2)
            shouldWin = Bool.random()
            numRounds += 1
        }
    }
    
    func newGame() {
        appChoice = Int.random(in: 0...2)
        shouldWin = Bool.random()
        numRounds = 1
        userScore = 0
    }
}

#Preview {
    ContentView()
}
