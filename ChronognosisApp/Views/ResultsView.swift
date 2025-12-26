import SwiftUI

struct ResultsView: View {
    let diagnosisResults: [DiagnosisResult]
    let onAnalyze: () -> Void
    @State private var selectedDiagnosis: DiagnosisResult?
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(alignment: .leading, spacing: 12) {
                Text("Diagnostic Results")
                    .font(.title2)
                    .fontWeight(.bold)
                
                if diagnosisResults.isEmpty {
                    Text("Run analysis to see differential diagnosis predictions.")
                        .font(.body)
                        .foregroundColor(.secondary)
                } else {
                    Text("Differential diagnosis probabilities based on symptom profile.")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.systemBackground))
            
            if diagnosisResults.isEmpty {
                // Empty state
                VStack(spacing: 20) {
                    Spacer()
                    
                    Image(systemName: "chart.bar.doc.horizontal")
                        .font(.system(size: 60))
                        .foregroundColor(.blue.opacity(0.6))
                    
                    VStack(spacing: 8) {
                        Text("No Analysis Yet")
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        Text("Complete patient information and symptom assessment, then run analysis to see diagnostic predictions.")
                            .font(.body)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    
                    Button(action: onAnalyze) {
                        HStack {
                            Image(systemName: "brain")
                            Text("Run Analysis")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                    }
                    
                    Spacer()
                }
            } else {
                // Results content
                ScrollView {
                    LazyVStack(spacing: 16) {
                        // Top diagnosis highlight
                        if let topDiagnosis = diagnosisResults.first {
                            TopDiagnosisCard(diagnosis: topDiagnosis)
                                .padding(.top)
                        }
                        
                        // All diagnoses list
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("All Diagnoses")
                                    .font(.headline)
                                Spacer()
                                Button("Run New Analysis") {
                                    onAnalyze()
                                }
                                .font(.caption)
                                .foregroundColor(.blue)
                            }
                            
                            ForEach(diagnosisResults) { diagnosis in
                                DiagnosisRowView(diagnosis: diagnosis) {
                                    selectedDiagnosis = diagnosis
                                }
                            }
                        }
                        
                        // Disclaimer
                        DisclaimerCard()
                            .padding(.bottom, 20)
                    }
                    .padding(.horizontal)
                }
            }
        }
        .navigationBarHidden(true)
        .sheet(item: $selectedDiagnosis) { diagnosis in
            DiagnosisDetailView(diagnosis: diagnosis)
        }
    }
}

struct TopDiagnosisCard: View {
    let diagnosis: DiagnosisResult
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                Text("Most Likely Diagnosis")
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(diagnosis.name)
                        .font(.title2)
                        .fontWeight(.bold)
                    Spacer()
                    Text(diagnosis.probabilityPercentage)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                }
                
                Text(diagnosis.fullName)
                    .font(.body)
                    .foregroundColor(.secondary)
                
                Text(diagnosis.description)
                    .font(.body)
                    .foregroundColor(.primary)
                    .padding(.top, 4)
            }
            
            // Probability bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 8)
                        .cornerRadius(4)
                    
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: geometry.size.width * CGFloat(diagnosis.probability), height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(height: 8)
        }
        .padding()
        .background(Color.blue.opacity(0.05))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.blue.opacity(0.2), lineWidth: 1)
        )
    }
}

struct DiagnosisRowView: View {
    let diagnosis: DiagnosisResult
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 16) {
                // Probability circle
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 3)
                        .frame(width: 50, height: 50)
                    
                    Circle()
                        .trim(from: 0, to: CGFloat(diagnosis.probability))
                        .stroke(colorForProbability(diagnosis.probability), lineWidth: 3)
                        .frame(width: 50, height: 50)
                        .rotationEffect(.degrees(-90))
                    
                    Text(String(format: "%.0f%%", diagnosis.probability * 100))
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(colorForProbability(diagnosis.probability))
                }
                
                // Diagnosis info
                VStack(alignment: .leading, spacing: 4) {
                    Text(diagnosis.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(diagnosis.fullName)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .font(.caption)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func colorForProbability(_ probability: Double) -> Color {
        if probability > 0.6 {
            return .green
        } else if probability > 0.3 {
            return .orange
        } else {
            return .red
        }
    }
}

struct DiagnosisDetailView: View {
    let diagnosis: DiagnosisResult
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text(diagnosis.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text(diagnosis.fullName)
                            .font(.title3)
                            .foregroundColor(.secondary)
                        
                        HStack {
                            Text("Probability:")
                            Text(diagnosis.probabilityPercentage)
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                        }
                        .font(.headline)
                        .padding(.top)
                    }
                    
                    Divider()
                    
                    // Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.headline)
                        
                        Text(diagnosis.description)
                            .font(.body)
                    }
                    
                    // Clinical Features (placeholder)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Key Clinical Features")
                            .font(.headline)
                        
                        Text(getKeyFeaturesForDiagnosis(diagnosis.name))
                            .font(.body)
                    }
                    
                    Spacer(minLength: 50)
                }
                .padding()
            }
            .navigationTitle("Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
    }
    
    private func getKeyFeaturesForDiagnosis(_ name: String) -> String {
        switch name {
        case "PSP":
            return "• Vertical gaze palsy\n• Early falls and postural instability\n• Axial rigidity\n• Poor response to levodopa"
        case "LBD":
            return "• Resting tremor\n• Bradykinesia\n• Rigidity\n• Good initial response to levodopa"
        case "MSA":
            return "• Autonomic dysfunction\n• Cerebellar signs\n• Poor response to levodopa\n• Early onset urinary incontinence"
        case "CBD":
            return "• Asymmetric rigidity\n• Apraxia\n• Cortical sensory loss\n• Poor response to levodopa"
        case "AD":
            return "• Memory loss\n• Cognitive decline\n• Late-onset parkinsonian features\n• Behavioral changes"
        case "FTLD":
            return "• Personality changes\n• Executive dysfunction\n• Language difficulties\n• Behavioral disinhibition"
        default:
            return "Mixed pathology presenting with features of multiple conditions."
        }
    }
}

struct DisclaimerCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.orange)
                Text("Important Disclaimer")
                    .font(.headline)
                    .foregroundColor(.orange)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("• This tool is for research and educational purposes only")
                Text("• Not approved for clinical diagnosis or medical decisions")
                Text("• Always consult qualified healthcare professionals")
                Text("• Results should be interpreted in clinical context")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.orange.opacity(0.1))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.orange.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    ResultsView(diagnosisResults: [], onAnalyze: {})
}