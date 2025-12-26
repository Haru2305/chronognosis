import SwiftUI

struct PatientInfoView: View {
    @Binding var ageAtOnset: Double
    @Binding var isMale: Bool
    @Binding var hasFamilyHistory: Bool
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Patient Information")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Please provide basic patient information for more accurate diagnosis prediction.")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .padding(.top)
                
                // Age at Onset
                VStack(alignment: .leading, spacing: 12) {
                    Text("Age at Symptom Onset")
                        .font(.headline)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Age: \(Int(ageAtOnset)) years")
                                .font(.body)
                                .foregroundColor(.primary)
                            Spacer()
                        }
                        
                        Slider(value: $ageAtOnset, in: 30...90, step: 1) {
                            Text("Age at Onset")
                        }
                        .accentColor(.blue)
                        
                        HStack {
                            Text("30")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("90")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Sex
                VStack(alignment: .leading, spacing: 12) {
                    Text("Sex")
                        .font(.headline)
                    
                    Picker("Sex", selection: $isMale) {
                        Text("Male").tag(true)
                        Text("Female").tag(false)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Family History
                VStack(alignment: .leading, spacing: 12) {
                    Text("Family History")
                        .font(.headline)
                    
                    HStack {
                        Toggle("Family history of neurodegenerative disease", isOn: $hasFamilyHistory)
                            .toggleStyle(SwitchToggleStyle(tint: .blue))
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Information Card
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.blue)
                        Text("Important Information")
                            .font(.headline)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("• Age at symptom onset is a key predictor")
                        Text("• Earlier onset (<65) may suggest MSA or FTLD")
                        Text("• Later onset (>70) may suggest AD")
                        Text("• Family history increases risk for certain conditions")
                    }
                    .font(.body)
                    .foregroundColor(.secondary)
                    
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(12)
                
                Spacer(minLength: 100)
            }
            .padding()
        }
    }
}

#Preview {
    PatientInfoView(
        ageAtOnset: .constant(65),
        isMale: .constant(true),
        hasFamilyHistory: .constant(false)
    )
}