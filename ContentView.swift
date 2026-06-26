import SwiftUI
import AVFoundation
import AVKit
import CoreML
import Vision
struct ContentView: View {
    @State private var path = NavigationPath()
    var body:some View{
        NavigationStack(path: $path){
            ScrollView{
                VStack(alignment: .center,spacing:24){
                    Image(systemName:"hands.sparkles").resizable().scaledToFit().frame(width:200,height:120).foregroundColor(.black).padding(.top, 30)
                    Text("Hello ASL").font(.largeTitle).bold().foregroundColor(.black)
                    Text("Learn sign language in a simple and friendly way.")
                        .font(.title2).multilineTextAlignment(.center).padding(.horizontal).foregroundColor(.black.opacity(0.55))
                    Text("Start Learning").font(.title2).bold().foregroundColor(.black.opacity(0.65)).padding(.top)
                    NavigationLink{
                        AlphabetModuleView()
                    } 
                    label: {
                        moduleCard(
                            title:"Alphabet A-F", description:"Learn your first letters in sign language ✨",color:Color.blue.opacity(0.65))
                    }
                    NavigationLink{
                        PhrasesModuleView()
                    } 
                    label: {
                        moduleCard(
                            title:"Everyday Phrases", description:"Useful Signs for daily conversation ✨",color:Color.purple.opacity(0.65)
                        )
                    }
                }
                .padding(45)
                .frame(maxWidth:550)
                .frame(maxWidth: .infinity)
                Text("Learn basic sign language through simple lessons, quizzes, and guided pratice. \nWhile you practice, the app uses on-device gesture recognition to observe\n selected hand signs and provide real-time feedback,\n to support strep-by-step learning.")
                    .font(.body.weight(.semibold))
                    .foregroundColor(.black.opacity(0.58))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal,40)
                    .padding(.top,10)
            }
            .appBackground()
        }
    }
    func moduleCard(title:String, description:String, color: Color)-> some View{
        VStack(alignment: .leading){
            Text(title).font(.largeTitle).bold().foregroundColor(.black)
            Text(description).font(.title2).foregroundColor(.black.opacity(0.75))
        }
        .padding(25).frame(maxWidth: .infinity, alignment: .leading).background(color).cornerRadius(16).shadow(color: color.opacity(0.4),radius:8)
    }
}
struct AlphabetModuleView: View{
    @AppStorage("CompletedLetters") private var CompletedLetters: String = ""
    private var learnedCount: Int{
        CompletedLetters.count
    }
    private var totalLetters=6
    var body: some View{
        ScrollView{
            VStack(alignment: .center, spacing:16){
                Text("Alphabet A-F").font(.largeTitle).bold().foregroundColor(.black)
                Text("Learn, quiz yourself and practice the first six letters in ASL sign language 😃").font(.title2).foregroundColor(.black)
                VStack(alignment: .leading,spacing:8){
                    Text("Your progress").font(.title2).foregroundColor(.black)
                    ProgressView(
                        value:Double(learnedCount), 
                        total: Double(totalLetters)
                    )
                    Text("\(learnedCount) of \(totalLetters) letters learned")
                        .font(.body)
                        .foregroundColor(.black.opacity(0.72))
                    Button{
                        CompletedLetters=""
                    }label: {
                        Text("Reset Progress").bold().font(.body).foregroundColor(.black.opacity(0.85))
                    }
                    .padding(.top, 6)
                    .buttonStyle(BorderedProminentButtonStyle())
                    .tint(.teal.opacity(0.55))
                }
                VStack(spacing:16){
                    NavigationLink{
                        StartLearningView()
                    } label:{
                        actionCard(
                            icon: "book.fill",title: "Start learning",color: .pink.opacity(0.47)
                        )
                    }
                    NavigationLink{
                        QuizView()
                    } label:{
                        actionCard(
                            icon:"questionmark.circle.fill",title:"Take a Quiz",color: Color(red: 0.47, green: 0.88, blue: 0.95).opacity(0.85)
                        )
                    }
                    NavigationLink{
                        PracticeView()
                    } label: {
                        actionCard(
                            icon:"camera.fill",title:"Practice on Your Own",color: .red.opacity(0.54)
                        )
                    }
                }
                .frame(maxWidth:550)
                .frame(maxWidth: .infinity)
            }
            .padding()
            .ignoresSafeArea()
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Home")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.black)
                }
            }
        }
        .appBackground()
    }
    func actionCard(icon: String, title: String, color:Color)-> some View{
        HStack(spacing: 16){
            Image(systemName:icon).font(.largeTitle).bold().foregroundColor(.black.opacity(0.6))
            Text(title).font(.largeTitle).bold().foregroundColor(.black)
            Spacer()
        }
        .padding(25)
        .frame(maxWidth: .infinity) .background(color.opacity(0.85)).cornerRadius(16).shadow(color:color.opacity(0.4),radius:65)
    }
}
struct StartLearningView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("CompletedLetters") private var CompletedLetters:String=""
    let lessons: [(id: String, title: String, desc: String, color: Color)] = [
        ("A","A","Closed fist, thumb to the side",Color.green.opacity(0.47)),
        ("B","B","Fingers up, thumb across palm,", Color.pink.opacity(0.45)),
        ("C","C","Hand shaped like C", Color.blue.opacity(0.55)),
        ("D","D","Index up, fingers touch thumb", Color.purple.opacity(0.65)),
        ("E","E","Fingers bent inwards", Color.orange.opacity(0.55)),
        ("F","F","Thumb and index touch", Color.red.opacity(0.45))
    ]
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    private var learnedCount: Int{
        CompletedLetters.count
    }
    private let totlaLetters = 6
    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                Spacer().frame(height: 125)
                LazyVGrid(columns: columns, spacing: 24) {
                    ForEach(Array(lessons.indices), id: \.self) { index in
                        let lesson = lessons[index]
                        NavigationLink {
                            LessonDetailView(
                                lessons: lessons.map{
                                    (id: $0.id, title: $0.title, desc: $0.desc)
                                },
                                currentIndex: index
                            )
                        } label: {
                            VStack(spacing: 6){
                                Text(lesson.title).font(.largeTitle) .bold().foregroundColor(.black)
                                Text(lesson.desc).font(.title2)
                                    .foregroundColor(.black.opacity(0.63))
                                    .padding(.horizontal)
                                if CompletedLetters.contains(lesson.id){
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.black.opacity(0.77)).font(.title2)
                                }
                            }
                            .frame(maxWidth: 3500, minHeight: 130)
                            .background(lesson.color.opacity(0.85))
                            .cornerRadius(20)
                            .shadow(color: lesson.color.opacity(0.5), radius: 8)
                        }
                    }
                }.padding()
                Spacer()
                Button{
                    dismiss()
                } label: {
                    Text("Back To Home")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.pink.opacity(0.39))
                        .foregroundColor(.black)
                    
                        .cornerRadius(12)
                }
                .frame(maxWidth: 420)  
                .padding(.top, 24)
                Spacer() 
            }
            .frame(maxWidth: .infinity, minHeight: 600) 
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Letters")
                    .font(.title2.bold())
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
        .ignoresSafeArea()
    }
}
struct LessonDetailView: View {
    let lessons: [(id: String, title: String, desc: String)]
    @State var currentIndex: Int
    @AppStorage("CompletedLetters") private var CompletedLetters: String = ""
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        let lesson = lessons[currentIndex]
        ScrollView {
            VStack(spacing: 20) {
                Text(lesson.title)
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.black)
                if let url = Bundle.main.url(forResource: lesson.title, withExtension:"mp4"){
                    VideoPlayer(player: AVPlayer(url: url))
                        .aspectRatio(16/9, contentMode: .fill)
                        .frame(maxWidth: .infinity)
                        .frame(height: 315)
                        .clipped()
                        .cornerRadius(19)
                        .padding(.horizontal)
                }
                else{
                    Text("Video Not Found!!")
                        .foregroundColor(.black).bold()
                }
                Text(lesson.desc)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black)
                Button {
                    if !CompletedLetters.contains(lesson.id) {
                        CompletedLetters.append(lesson.id)  
                    }
                } label: {
                    HStack {
                        Image(systemName:
                                CompletedLetters.contains(lesson.id)
                              ? "checkmark.circle.fill"
                              : "circle"
                        )
                        Text(
                            CompletedLetters.contains(lesson.id)
                            ? "Completed"
                            : "Mark as completed"
                        )
                        .fontWeight(.semibold)
                    }
                    .foregroundColor(
                        CompletedLetters.contains(lesson.id)
                        ? .white
                        : .black
                    )
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        CompletedLetters.contains(lesson.id)
                        ? Color.green.opacity(0.7)
                        : Color.blue.opacity(0.45)
                    )
                    .cornerRadius(14)
                }
                Button {
                    dismiss()
                } label: {
                    Text("Back to Home")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black.opacity(0.88))
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }
            }
            .padding()
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Learn • \(lesson.title)")
                    .font(.title2)
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
}
struct QuizQuestion{
    let imageName:String
    let question: String
    let options: [String]
    let CorrectAnswer: String
}
struct QuizView: View{
    let questions: [QuizQuestion]=[
        QuizQuestion(
            imageName:"A_asl",
            question:"Which letter is this sign?",
            options:["A","D","E","C"],
            CorrectAnswer:"A"
        ),
        QuizQuestion(
            imageName:"E_asl",
            question:"Which letter is this sign?",
            options:["C","D","A","E"],
            CorrectAnswer:"E"
        ),
        QuizQuestion(
            imageName:"B_asl",
            question:"Which letter is this sign?",
            options:["E","A","F","B"],
            CorrectAnswer:"B"
        ),
        QuizQuestion(
            imageName:"C_asl",
            question:"Which letter is this sign?",
            options:["E","A","C","B"],
            CorrectAnswer:"C"
        )
    ]
    @State private var currentIndex=0
    @State private var selectedAnswer:String? = nil
    @State private var score=0
    @State private var showResult=false
    @Environment(\.dismiss) private var dismiss
    
    var body:some View{
        VStack(spacing:24){
            Text("Quiz A-F").font(.largeTitle).bold().foregroundColor(.black.opacity(0.88))
            if showResult{
                VStack(spacing:22){
                    Text("🎉")
                        .font(.system(size: 65, weight: .bold, design: .default))
                        .padding(.top, 10)
                    Text("Quiz Completed!!")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.black)
                    VStack(spacing: 12) {
                        Text("Your Score")
                            .font(.title2)
                            .foregroundColor(.black.opacity(0.7))
                        Text("\(score) / \(questions.count)")
                            .font(.largeTitle).bold()
                            .foregroundColor(.black)
                        Text(score == questions.count ? "Perfect! You're a star 🌟" : "Nice work! Keep practicing 💪")
                            .font(.title2)
                            .foregroundColor(.black.opacity(0.7))
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.35))
                    .cornerRadius(20)
                    .shadow(radius: 8)
                    
                    Button("Restart Quiz"){
                        restartQuiz()
                    }
                    .frame(maxWidth: 250)
                    .padding()
                    .background(Color.blue.opacity(0.6))
                    .foregroundColor(.black)
                    .font(.title2).bold()
                    .cornerRadius(12)
                }
                Button{
                    dismiss()
                } label: {
                    Text("Back to Home")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple.opacity(0.63))
                        .foregroundColor(.black.opacity(0.78))
                        .cornerRadius(12)
                }
                .padding()
                .frame(maxWidth:300)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            else{
                Text(questions[currentIndex].question).font(.largeTitle).foregroundColor(.black.opacity(0.85))
                Image(questions[currentIndex].imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 300)
                    .frame(maxWidth:.infinity, alignment: .center)
                    .padding(.vertical,20)
                VStack(spacing:15){
                    ForEach(questions[currentIndex].options, id: \.self){ option in 
                        Button{
                            selectAnswer(option)
                        } label: {
                            Text(option)
                                .foregroundColor(.black.opacity(0.66))
                                .font(.title2)
                                .frame(maxWidth:.infinity)
                                .padding()
                                .background(ButtonColor(option))
                                .cornerRadius(13)
                        }
                        .disabled(selectedAnswer != nil)
                    }
                }
                if selectedAnswer != nil{
                    Button("Next"){
                        GoToNext()
                    }
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(.top)
                    .buttonStyle(BorderedProminentButtonStyle())
                    .tint(.black.opacity(0.85))
                    .padding(.horizontal)
                }
            }
            Spacer()
        }
        .padding()
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Quiz")
                    .font(.title2.bold())
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
    func selectAnswer(_ option:String){
        selectedAnswer=option
        if option == questions[currentIndex].CorrectAnswer{
            score+=1
        }
    }
    func ButtonColor(_ option: String)->Color{
        guard let selected = selectedAnswer else{
            return Color.white.opacity(0.45)
        }
        if option == questions[currentIndex].CorrectAnswer{
            return Color.green.opacity(0.66)
        }
        if option == selected{
            return Color.red.opacity(0.56)
        }
        return Color.white.opacity(0.45)
    }
    func GoToNext(){
        selectedAnswer=nil
        if currentIndex<questions.count-1{
            currentIndex+=1
        }
        else{
            showResult=true
        }
    }
    func restartQuiz(){
        currentIndex=0
        score=0
        selectedAnswer=nil
        showResult=false
    }
}
struct PracticeView: View {
    @State private var prediction: String = "No Hand"
    @State private var stablePrediction: String = "No Hand"
    @State private var buffer: [String] = []
    @State private var detected: Set<String> = []
    @State private var finished = false
    var body: some View {
        VStack(spacing: 18){
            Text("Practice A B C")
                .font(.largeTitle.bold())
                .foregroundColor(.black.opacity(0.92))
            Text("Show the above signs in any order")
                .font(.title2.bold())
                .foregroundColor(.black.opacity(0.88))
            CameraView(prediction: $prediction)
                .frame(width:320,height:420)
                .cornerRadius(20)
                .shadow(radius:10)
                .onAppear { startReadingLoop() }
            Text(stablePrediction)
                .font(.largeTitle.bold())
                .foregroundColor(.black)
                .padding(.top,5)
            HStack(spacing: 30){
                CheckCircle(letter:"A", done: detected.contains("A"))
                CheckCircle(letter:"B", done: detected.contains("B"))
                CheckCircle(letter:"C", done: detected.contains("C"))
            }
            .padding(.top,10)
            if finished {
                VStack(spacing:12){
                    Text("🎉 Congratulations!")
                        .font(.largeTitle.bold())
                        .foregroundColor(.black.opacity(0.77))
                    Text("You have perfected A B C")
                        .font(.title2.bold())
                        .foregroundColor(.black)
                    Button("Try Again") {
                        resetPractice()
                    }
                    .padding(.horizontal,25)
                    .padding(.vertical,12)
                    .background(Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .padding(.top,10)
            }
            Text("*The gesture recognition model currently classifies letters A, B and C")
                .font(.body.bold())
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
        .frame(maxWidth:.infinity,maxHeight:.infinity)
        .toolbar {
            ToolbarItem(placement:.principal){
                Text("Practice")
                    .font(.title2.bold())
                    .foregroundColor(.black)
            }
        }
        .appBackground()
    }
}
extension PracticeView {
    func startReadingLoop(){
        Timer.scheduledTimer(withTimeInterval: 0.20, repeats: true) { _ in
            stabilise(prediction)
        }
    }
    
    func stabilise(_ value:String){
        
        if value != "A" && value != "B" && value != "C" {
            stablePrediction = value
            return
        }
        
        buffer.append(value)
        if buffer.count > 8 { buffer.removeFirst() }
        
        let counts = Dictionary(grouping: buffer, by: {$0}).mapValues{$0.count}
        
        if let stable = counts.first(where: {$0.value >= 4})?.key {
            if stablePrediction != stable {
                stablePrediction = stable
                detected.insert(stable)
                
                if detected.count == 3 {
                    finished = true
                }
            }
        }
    }
    
    func resetPractice(){
        detected.removeAll()
        buffer.removeAll()
        stablePrediction = "No Hand"
        finished = false
    }
}
struct CheckCircle: View {
    let letter: String
    let done: Bool
    var body: some View {
        VStack(spacing:6){
            ZStack{
                Circle()
                    .stroke(done ? Color.green : Color.black,lineWidth:2)
                    .frame(width:35,height:35)
                if done {
                    Image(systemName:"checkmark")
                        .font(.title2.bold())
                        .foregroundColor(.green)
                }
            }
            Text(letter)
                .font(.body)
                .foregroundColor(.black)
        }
    }
}
struct PhrasesModuleView: View {
    @AppStorage("CompletedPhrases") private var CompletedPhrases: String = ""
    private let totalPhrases = 6
    private var learnedCount: Int {
        CompletedPhrases.isEmpty ? 0 : CompletedPhrases.split(separator: ",").count
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing:16){
                Text("Everyday Phrases").font(.largeTitle).bold().foregroundColor(.black)
                Text("Learn, quiz and practice common phrases used in daily conversations.").font(.title2).foregroundColor(.black)
                VStack(alignment: .leading,spacing:8){
                    Text("Your progress").font(.title2).foregroundColor(.black)
                    ProgressView(
                        value:Double(learnedCount), 
                        total: Double(totalPhrases)
                    )
                    Text("\(learnedCount) of \(totalPhrases) letters learned")
                        .font(.body)
                        .foregroundColor(.black.opacity(0.72))
                    Button{
                        CompletedPhrases=""
                    }label: {
                        Text("Reset Progress").bold().font(.body).foregroundColor(.black.opacity(0.85))
                    }
                    .padding(.top, 6)
                    .buttonStyle(BorderedProminentButtonStyle())
                    .tint(.teal.opacity(0.55))
                }
                VStack(spacing:16){
                    NavigationLink{
                        LearnPhrasesView()
                    } label:{
                        actionCard(
                            icon: "book.fill",title: "Learn Phrases",color: Color(red:0.40,green: 0.70, blue:0.83)
                        )
                    }
                    NavigationLink{
                        PhraseQuizView()
                    } label:{
                        actionCard(
                            icon:"questionmark.circle.fill",title:"Phrase Quiz",color: Color(red:0.75,green:0.83,blue:0.97)
                        )
                    }
                    NavigationLink{
                        PhrasePracticeSelectorView()
                    } label: {
                        actionCard(
                            icon:"camera.fill",title:"Practice on Your Own",color: Color.pink.opacity(0.38)
                        )
                    }
                }
                .frame(maxWidth:550)
                .frame(maxWidth: .infinity)
            }
            .padding()
            .ignoresSafeArea()
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Home")
                    .font(.title2.bold())
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
    
    func actionCard(icon: String, title: String, color: Color) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.largeTitle).bold()
            Text(title)
                .font(.largeTitle)
                .bold()
            Spacer()
        }
        .foregroundColor(.black)
        .padding(25)
        .background(color)
        .cornerRadius(16)
        .shadow(radius: 6)
    }
}
struct LearnPhrasesView: View {
    let phrases = [
        ("Hello", "A friendly greeting", Color.green.opacity(0.37)),
        ("Sorry", "Apologize or express regret", Color.pink.opacity(0.35)),
        ("Please", "Make polite requests", Color.blue.opacity(0.45)),
        ("Thank you", "Express gratitude", Color.purple.opacity(0.55)),
        ("You're Welcome", "A reply To Thank You", Color.orange.opacity(0.45)),
        ("Yes or No", "Basic affirmative or negative response", Color.red.opacity(0.35))
    ]
    let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 24) {
                ForEach(Array(phrases.indices), id: \.self) { index in
                    NavigationLink {
                        PhraseDetailView(
                            phrases: phrases.map { $0.0 },
                            descriptions: phrases.map { $0.1 },
                            currentIndex: index
                        )
                    } label: {
                        VStack(spacing: 6){
                            Text(phrases[index].0).font(.largeTitle) .bold().foregroundColor(.black)
                            Text(phrases[index].1).font(.title2)
                                .foregroundColor(.black.opacity(0.63))
                                .padding(.horizontal)
                        }
                        .frame(maxWidth: 3500, minHeight: 130)
                        .background(phrases[index].2)
                        .cornerRadius(20)
                        .shadow(color: phrases[index].2, radius: 8)
                    }
                }
            }.padding()
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Phrases")
                    .font(.title2.bold())
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
}
struct PhraseDetailView: View {
    let phrases: [String]
    let descriptions: [String]
    @State var currentIndex: Int
    @AppStorage("CompletedPhrases") private var CompletedPhrases: String = ""
    @Environment(\.dismiss) private var dismiss
    private var completedArray: [String] {
        CompletedPhrases.isEmpty ? [] : CompletedPhrases.split(separator: ",").map(String.init)
    }
    private var isCompleted: Bool {
        completedArray.contains(phrases[currentIndex])
    }
    var body: some View {
        VStack(spacing: 24) {
            Text(phrases[currentIndex])
                .foregroundColor(.black.opacity(0.78))
                .font(.largeTitle)
                .bold()
            if let url = Bundle.main.url(forResource: phrases[currentIndex], withExtension:"mp4"){
                VideoPlayer(player: AVPlayer(url: url))
                    .aspectRatio(16/9, contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 315)
                    .clipped()
                    .cornerRadius(19)
                    .padding(.horizontal)
            }
            else{
                Text("Video Not Found!!")
                    .foregroundColor(.black).bold()
            }
            Text(descriptions[currentIndex])
                .font(.title2)
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
            Button {
                if !isCompleted {
                    var updated = completedArray
                    updated.append(phrases[currentIndex])
                    CompletedPhrases = updated.joined(separator: ",")
                }
            } label: {
                Text(isCompleted ? "Completed" : "Mark as Completed")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isCompleted ? Color.green.opacity(0.65) : Color.blue.opacity(0.5))
                    .foregroundColor(.black.opacity(0.78))
                    .cornerRadius(14)
            }
            Button {
                dismiss()
            } label: {
                Text("Back to Home")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue.opacity(0.55))
                    .foregroundColor(.black.opacity(0.85))
                    .cornerRadius(14)
            }
            Spacer()
        }
        .padding()
        .frame(maxWidth: 600)
        .frame(maxWidth: .infinity)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Phrase • \(phrases[currentIndex])")
                    .font(.title2)
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
}
struct QuizPQuestion{
    let imageName:String
    let question: String
    let options: [String]
    let CorrectAnswer: String
}
struct PhraseQuizView: View{
    let questions: [QuizPQuestion]=[
        QuizPQuestion(
            imageName:"sorry_asl",
            question:"What phrase is this?",
            options:["Sorry","Hello","Please","No"],
            CorrectAnswer:"Sorry"
        ),
        QuizPQuestion(
            imageName:"no_asl",
            question:"Which phrase is this?",
            options:["Yes","No","Thank You","Please"],
            CorrectAnswer:"No"
        ),
        QuizPQuestion(
            imageName:"tq_asl",
            question:"Which phrase is this?",
            options:["Hello","Sorry","Thank You","You're Welcome"],
            CorrectAnswer:"Thank You"
        ),
        QuizPQuestion(
            imageName:"please_asl",
            question:"Which phrase is this?",
            options:["Please","Yes","You're Welcome","Hello"],
            CorrectAnswer:"Please"
        )
    ]
    @State private var currentIndex=0
    @State private var selectedAnswer:String? = nil
    @State private var score=0
    @State private var showResult=false
    @Environment(\.dismiss) private var dismiss
    
    var body:some View{
        VStack(spacing:24){
            Text("Quiz Everyday Phrases").font(.largeTitle).bold().foregroundColor(.black.opacity(0.88))
            if showResult{
                VStack(spacing:22){
                    Text("🎉")
                        .font(.system(size: 65, weight: .bold, design: .default))
                        .padding(.top, 10)
                    Text("Quiz Completed!!")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.black)
                    VStack(spacing: 12) {
                        Text("Your Score")
                            .font(.headline)
                            .foregroundColor(.black.opacity(0.7))
                        Text("\(score) / \(questions.count)")
                            .font(.largeTitle).bold()
                            .foregroundColor(.black)
                        Text(score == questions.count ? "Perfect! You're a star 🌟" : "Nice work! Keep practicing 💪")
                            .font(.title2)
                            .foregroundColor(.black.opacity(0.7))
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.35))
                    .cornerRadius(20)
                    .shadow(radius: 8)
                    
                    Button("Restart Quiz"){
                        restartQuiz()
                    }
                    .frame(maxWidth: 250)
                    .padding()
                    .background(Color.blue.opacity(0.6))
                    .foregroundColor(.black)
                    .font(.title2).bold()
                    .cornerRadius(12)
                }
                Button{
                    dismiss()
                } label: {
                    Text("Back to Home")
                        .font(.title2)
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple.opacity(0.63))
                        .foregroundColor(.black.opacity(0.78))
                        .cornerRadius(12)
                }
                .padding()
                .frame(maxWidth:300)
                .frame(maxWidth: .infinity, alignment: .center)
            }
            else{
                Text(questions[currentIndex].question).font(.largeTitle).foregroundColor(.black.opacity(0.85))
                Image(questions[currentIndex].imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 300)
                    .frame(maxWidth:.infinity, alignment: .center)
                    .padding(.vertical,20)
                VStack(spacing:15){
                    ForEach(questions[currentIndex].options, id: \.self){ option in 
                        Button{
                            selectAnswer(option)
                        } label: {
                            Text(option)
                                .foregroundColor(.black.opacity(0.66))
                                .font(.title2)
                                .frame(maxWidth:.infinity)
                                .padding()
                                .background(ButtonColor(option))
                                .cornerRadius(13)
                        }
                        .disabled(selectedAnswer != nil)
                    }
                }
                if selectedAnswer != nil{
                    Button("Next"){
                        GoToNext()
                    }
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(.top)
                    .buttonStyle(BorderedProminentButtonStyle())
                    .tint(.black.opacity(0.85))
                    .padding(.horizontal)
                }
            }
            Spacer()
        }
        .padding()
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Quiz")
                    .font(.title2.bold())
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
    func selectAnswer(_ option:String){
        selectedAnswer=option
        if option == questions[currentIndex].CorrectAnswer{
            score+=1
        }
    }
    func ButtonColor(_ option: String)->Color{
        guard let selected = selectedAnswer else{
            return Color.white.opacity(0.45)
        }
        if option == questions[currentIndex].CorrectAnswer{
            return Color.green.opacity(0.66)
        }
        if option == selected{
            return Color.red.opacity(0.56)
        }
        return Color.white.opacity(0.45)
    }
    func GoToNext(){
        selectedAnswer=nil
        if currentIndex<questions.count-1{
            currentIndex+=1
        }
        else{
            showResult=true
        }
    }
    func restartQuiz(){
        currentIndex=0
        score=0
        selectedAnswer=nil
        showResult=false
    }
}
struct PhrasePracticeView: View {
    let phraseName: String
    var body: some View {
        VStack(spacing: 28) {
            Text("Practice • \(phraseName)")
                .font(.largeTitle)
                .foregroundColor(.black.opacity(0.95))
                .bold()
                .padding(.top)
            if let url = Bundle.main.url(forResource: phraseName, withExtension: "mp4") {
                VStack(spacing: 8) {
                    Text("Watch and copy")
                        .font(.title2).bold()
                        .foregroundColor(.black.opacity(0.87))
                    
                    VideoPlayer(player: {
                        let player = AVPlayer(url: url)
                        player.actionAtItemEnd = .pause
                        return player
                    }())
                    .aspectRatio(16/9, contentMode: .fit)
                    .frame(maxWidth: 700)
                    .cornerRadius(22)
                    
                }
            }
            VStack(spacing: 8) {
                
                Text("Your practice")
                    .font(.title2).bold()
                    .foregroundColor(.black.opacity(0.76))
                
                MirrorCameraView()
                    .aspectRatio(4/3, contentMode: .fit)
                    .frame(maxWidth: 500)
                    .cornerRadius(22)
                    .shadow(radius: 10)
                
            }
            
            Text("Try to replicate the sign shown above")
                .font(.title2.weight(.semibold))
                .foregroundColor(.black.opacity(0.76))
                .padding()
            Text("*The gesture recognition model is currently trained to classify letters A, B and C")
                .font(.body).foregroundColor(.black.opacity(0.88)).multilineTextAlignment(.center).padding(.horizontal)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .appBackground()
    }
}
struct PhrasePracticeSelectorView: View {
    let phrases = ["Hello", "Sorry", "Thank you","Please","Yes or No","You're Welcome"]
    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack(spacing: 8) {
                    Image(systemName: "hand.wave.fill")
                        .font(.largeTitle)
                        .foregroundColor(.black.opacity(0.80))
                        .padding()
                        .background(
                            Circle()
                                .fill(Color.pink.opacity(0.6))
                        )
                    
                    Text("Practice Phrases")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.black)
                    
                    Text("Choose a phrase and copy the sign")
                        .font(.title2.weight(.bold))
                        .foregroundColor(.black.opacity(0.65))
                }
                .padding(.top, 30)
                
                VStack(spacing: 16) {
                    ForEach(phrases, id: \.self) { phrase in
                        NavigationLink {
                            PhrasePracticeView(phraseName: phrase)
                        } label: {
                            phraseCard(title: phrase)
                        }
                    }
                }
                .padding(.horizontal, 24)
                
                Spacer(minLength: 40)
            }
            .frame(maxWidth: .infinity)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Practice")
                    .font(.title2.bold())
                    .foregroundColor(.black)   
            }
        }
        .appBackground()
    }
}
func phraseCard(title: String) -> some View {
    HStack {
        Image(systemName: "play.circle.fill")
            .font(.title2)
            .foregroundColor(.black.opacity(0.66))
        
        Text(title)
            .font(.title2.weight(.semibold))
            .foregroundColor(.black.opacity(0.72))
        
        Spacer()
        
        Image(systemName: "chevron.right")
            .foregroundColor(.black.opacity(0.90))
    }
    .padding()
    .background(
        LinearGradient(
            colors: [
                Color.orange.opacity(0.57),
                Color.pink.opacity(0.50)
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    )
    .cornerRadius(18)
    .shadow(color: .black.opacity(0.15), radius:8, x:0, y:4)
}
struct AppBackgroundModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.14, green: 0.73, blue: 1.43),
                        Color(red: 0.38, green: 0.45, blue: 0.98)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
    }
}
struct CameraView: UIViewRepresentable {
    
    @Binding var prediction: String
    
    func makeUIView(context: Context) -> UIView {
        
        let view = UIView(frame: .zero)
        
        let session = AVCaptureSession()
        session.sessionPreset = .high
        
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                   for: .video,
                                                   position: .front),
              let input = try? AVCaptureDeviceInput(device: device) else {
            print("❌ Camera not available")
            return view
        }
        
        session.addInput(input)
        
        let output = AVCaptureVideoDataOutput()

        output.videoSettings = [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA
        ]
        
        output.setSampleBufferDelegate(
            context.coordinator,
            queue: DispatchQueue(label: "camera.queue")
        )
        
        session.addOutput(output)
        
        if let connection = output.connection(with: .video) {
            if connection.isVideoOrientationSupported {
                connection.videoOrientation = .portrait
            }
            if connection.isVideoMirroringSupported {
                connection.isVideoMirrored = true
            }
        }
        
        let preview = AVCaptureVideoPreviewLayer(session: session)
        preview.videoGravity = .resizeAspectFill
        preview.frame = view.bounds
        view.layer.addSublayer(preview)
        
        context.coordinator.previewLayer = preview
        context.coordinator.session = session
   
        DispatchQueue.global(qos: .userInitiated).async {
            session.startRunning()
        }
        
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        DispatchQueue.main.async {
            context.coordinator.previewLayer?.frame = uiView.bounds
            
            if let connection = context.coordinator.previewLayer?.connection,
               connection.isVideoOrientationSupported {
                connection.videoOrientation = currentOrientation()
            }
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    class Coordinator: NSObject, AVCaptureVideoDataOutputSampleBufferDelegate {
        
        var parent: CameraView
        var previewLayer: AVCaptureVideoPreviewLayer?
        var session: AVCaptureSession?
        
        init(parent: CameraView) {
            self.parent = parent
        }
        
        func captureOutput(_ output: AVCaptureOutput,
                           didOutput sampleBuffer: CMSampleBuffer,
                           from connection: AVCaptureConnection) {
            
            guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else {
                return
            }
            
            let orientation = imageOrientation()
            
            SignPredictor.shared.predict(
                from: pixelBuffer,
                completion: { label in
                    DispatchQueue.main.async {
                        self.parent.prediction = label
                    }
                },
                progress: { live in
                    DispatchQueue.main.async {
                        self.parent.prediction = live
                    }
                }
            )
        }
    }
}


struct MirrorCameraView: UIViewRepresentable {
    class CameraUIView: UIView {
        var previewLayer: AVCaptureVideoPreviewLayer?
        override func layoutSubviews() {
            super.layoutSubviews()
            previewLayer?.frame = bounds
            if let connection = previewLayer?.connection,
               connection.isVideoOrientationSupported {
                connection.videoOrientation = currentOrientation()
            }
        }
    }
    func makeUIView(context: Context) -> UIView {
        let view = CameraUIView()
        let session = AVCaptureSession()
        session.sessionPreset = .high
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                   for: .video,
                                                   position: .front),
              let input = try? AVCaptureDeviceInput(device: device) else {
            print("❌ Camera not available")
            return view
        }
        session.addInput(input)
        let preview = AVCaptureVideoPreviewLayer(session: session)
        preview.videoGravity = .resizeAspectFill
        view.layer.addSublayer(preview)
        view.previewLayer = preview
        DispatchQueue.global(qos: .userInitiated).async {
            session.startRunning()
        }
        return view
    }
    func updateUIView(_ uiView: UIView, context: Context) {
        DispatchQueue.main.async {
            guard let cameraView = uiView as? CameraUIView,
                  let connection = cameraView.previewLayer?.connection,
                  connection.isVideoOrientationSupported else { return }
            connection.videoOrientation = currentOrientation()
        }
    }
}

func currentOrientation() -> AVCaptureVideoOrientation {
    
#if targetEnvironment(macCatalyst) || os(macOS)
    return .portrait
    
#else
    guard let windowScene = UIApplication.shared.connectedScenes
        .first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene
    else {
        return .portrait
    }
    
    switch windowScene.interfaceOrientation {
    case .portrait:
        return .portrait
    case .portraitUpsideDown:
        return .portraitUpsideDown
    case .landscapeLeft:
        return .landscapeLeft
    case .landscapeRight:
        return .landscapeRight
    default:
        return .portrait
    }
#endif
}

func imageOrientation() -> CGImagePropertyOrientation {
    
#if targetEnvironment(macCatalyst) || os(macOS)
    return .upMirrored
    
#else
    guard let windowScene = UIApplication.shared.connectedScenes
        .first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene
    else {
        return .leftMirrored
    }
    switch windowScene.interfaceOrientation {
    case .portrait:
        return .leftMirrored
    case .portraitUpsideDown:
        return .rightMirrored
    case .landscapeLeft:
        return .downMirrored
    case .landscapeRight:
        return .upMirrored
    default:
        return .leftMirrored
    }
#endif
}

class SignPredictor {
    private var lastPrediction: String = ""
    private var stablePrediction: String = ""
    private var repeatCount: Int = 0
    private let requiredRepeats = 6
    static let shared = SignPredictor()
    private var model: Alpha
    private let handPoseRequest: VNDetectHumanHandPoseRequest = { 
        let request = VNDetectHumanHandPoseRequest()
        request.maximumHandCount = 1
        return request
    }()
    private init() {
        do {
            guard let modelURL = Bundle.main.url(
                forResource: "Alpha",
                withExtension: "mlmodel"
            ) else {
                fatalError("❌ Alpha.mlmodel not found")
            }
            let compiledURL = try MLModel.compileModel(at: modelURL)
            let compiledModel = try MLModel(contentsOf: compiledURL)
            model = try Alpha(model: compiledModel)
            print("✅ Model compiled & loaded")
        } catch {
            fatalError("❌ Failed to load model: \(error)")
        }
    }
    func predict(from pixelBuffer: CVPixelBuffer,
                 completion: @escaping (String) -> Void,
                 progress: @escaping (String) -> Void) {
        
        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, options: [:])
        
        do {
            try handler.perform([handPoseRequest])
            
            guard let observation = handPoseRequest.results?.first else {
                progress("Detecting hand...")
                return
            }
            
            let keypoints = try observation.keypointsMultiArray()
            let prediction = try model.prediction(poses: keypoints)
            let label = prediction.label
            let confidence = prediction.labelProbabilities[label] ?? 0
            if confidence < 0.60 {
                progress("Adjust hand")
            } else if confidence < 0.90 {
                progress("Hold steady")
            }
            let newPrediction = confidence >= 0.90 ? label : "No hand"
            if newPrediction == lastPrediction {
                repeatCount += 1
            } else {
                repeatCount = 0
                lastPrediction = newPrediction
            }
            if repeatCount > requiredRepeats && stablePrediction != newPrediction {
                stablePrediction = newPrediction
                completion(stablePrediction)
            }
        } catch {
            progress("Processing...")
        }
    }
}

extension View {
    func appBackground() -> some View {
        self.modifier(AppBackgroundModifier())
    }
}

