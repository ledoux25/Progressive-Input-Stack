//
//  ContentView.swift
//  ProgressiveInputStact
//
//  Created by Sanguo Joseph Ledoux on 9/18/25.
//

import SwiftUI

struct ContentView: View {
    @State private var textController1 = ""
    @State private var textController2 = ""
    @State private var inputCount = 1
    @State private var sendReminder = false

    var textBinders: [Binding<String>] { [$textController1, $textController2] }

    private var isMaxInput: Bool {
        inputCount >= 3
    }

    @State private var inputs = [any View]()
    var body: some View {
        VStack {

            Text("Progressive Input Stack")
                .font(.title3.bold())
                .padding(.top)
            Spacer()
            ZStack {
                ForEach(0..<inputCount, id: \.self) { number in
                    let distanceFromTop = (inputCount - 1) - number
                    let scale = 1 - (0.045 * Double(distanceFromTop))

                    return
                        ZStack {
                            if isMaxInput {
                                HStack {
                                    Text("Send a reminder in 5 days")
                                        .font(.headline.bold())
                                        .foregroundStyle(.black.opacity(0.8))

                                    Spacer()
                                    Toggle("", isOn: $sendReminder)
                                        .toggleStyle(
                                            SwitchToggleStyle(tint: .black)
                                        )
                                        .frame(maxWidth: 50)
                                }
                                .transition(
                                    .asymmetric(
                                        insertion: .offset(x: 10000),
                                        removal: .identity
                                    )
                                )

                            } else {
                                TextField(
                                    "Friend's Name",
                                    text: textBinders[number]
                                )
                                .autocorrectionDisabled()

                            }

                        }
                        .zIndex(Double(number))
                        //                    .contentTransition(.interpolate)
                        .padding()
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(.white)
                        .clipShape(.rect(cornerRadius: 16))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(.black.opacity(0.2))
                        )
                        .padding()
                        .offset(y: Double((inputCount - 1) - number) * -9)
                        .scaleEffect(scale)

                        .transition(
                            .asymmetric(
                                insertion: .scale(scale: 1.1).combined(
                                    with: .opacity
                                ),
                                removal: .scale(scale: 1.1).combined(
                                    with: .opacity.combined(
                                        with: .offset(y: 10)
                                    )
                                )
                            )
                        )
                }

            }

            HStack {
                if inputCount > 1 {
                    Button {
                        withAnimation(.bouncy(duration: 0.4, extraBounce: 0.25)) {
                            inputCount -= 1
                            textController2 = ""
                        }
                    } label: {
                        Image(systemName: "arrow.left")
                            .foregroundStyle(.black)
                            .frame(width: 50, height: 50)
                            .background(.gray.opacity(0.3))
                            .font(.title3.bold())
                            .clipShape(.circle)
                    }
                    .transition(.opacity)
                }

                Spacer()

                Button {
                    withAnimation(.bouncy(duration: 0.45,extraBounce: 0.25)) {
                        if !isMaxInput {
                            inputCount += 1
                        }

                    }
                } label: {
                    HStack {
                        Image(systemName: isMaxInput ? "checkmark.circle" : "")
                            .transition(
                                .asymmetric(
                                    insertion: .scale.combined(with: .opacity),
                                    removal: .push(from: .trailing)
                                )
                            )
                        Text(isMaxInput ? "Done" : "Next")
                            .contentTransition(.numericText())
                        Image(systemName: isMaxInput ? "" : "arrow.right")
                    }

                }
                .foregroundStyle(.white)
                .padding(.vertical, 16)
                .frame(maxWidth: 130)
                .font(.title3.bold())
                .background(.black)
                .clipShape(.rect(cornerRadius: 24))

            }
            .padding(.horizontal, 32)
            Spacer()
        }
        .padding(.horizontal)

    }

}

#Preview {
    ContentView()
}
