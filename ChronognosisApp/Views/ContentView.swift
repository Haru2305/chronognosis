import SwiftUI

struct ContentView: View {
    @StateObject private var diagnosticEngine = DiagnosticEngine()
    @State private var symptoms = Symptom.sampleSymptoms
    @State private var ageAtOnset: Double = 65
    @State private var isMale: Bool = true
    @State private var hasFamilyHistory: Bool = false
    @State private var showingResults = false
    @State private var diagnosisResults: [DiagnosisResult] = []
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationView {
            TabView(selection: $selectedTab) {
                // Patient Info Tab
                PatientInfoView(ageAtOnset: $ageAtOnset, isMale: $isMale, hasFamilyHistory: $hasFamilyHistory)
                    .tabItem {
                        Image(systemName: "person.circle")
                        Text("Patient Info")
                    }
                    .tag(0)
                
                // Symptoms Tab
                SymptomsView(symptoms: $symptoms)
                    .tabItem {
                        Image(systemName: "list.clipboard")
                        Text("Symptoms")
                    }
                    .tag(1)
                
                // Results Tab
                ResultsView(diagnosisResults: diagnosisResults, onAnalyze: performAnalysis)
                    .tabItem {
                        Image(systemName: "chart.bar")
                        Text("Results")
                    }
                    .tag(2)
            }
            .navigationTitle("Chronognosis")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private func performAnalysis() {
        diagnosisResults = diagnosticEngine.predictDiagnosis(
            symptoms: symptoms,
            ageAtOnset: ageAtOnset,
            isMale: isMale,
            hasFamilyHistory: hasFamilyHistory
        )
        selectedTab = 2
    }
}

#Preview {
    ContentView()
}