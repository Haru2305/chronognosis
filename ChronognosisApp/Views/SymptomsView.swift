import SwiftUI

struct SymptomsView: View {
    @Binding var symptoms: [Symptom]
    @State private var searchText = ""
    @State private var selectedCategory: SymptomCategory? = nil
    @State private var showingOnsetDetails = false
    
    var filteredSymptoms: [Symptom] {
        var filtered = symptoms
        
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        if !searchText.isEmpty {
            filtered = filtered.filter { 
                $0.displayName.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return filtered
    }
    
    var presentSymptomsCount: Int {
        symptoms.filter { $0.isPresent }.count
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with summary
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Symptoms Assessment")
                        .font(.title2)
                        .fontWeight(.bold)
                    Spacer()
                    Text("\(presentSymptomsCount) selected")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                }
                
                Text("Select symptoms present in the patient and specify their onset timing.")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color(.systemBackground))
            
            // Search and Filter
            VStack(spacing: 12) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.secondary)
                    
                    TextField("Search symptoms...", text: $searchText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                
                // Category Filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        CategoryFilterButton(
                            title: "All",
                            isSelected: selectedCategory == nil,
                            color: .blue
                        ) {
                            selectedCategory = nil
                        }
                        
                        ForEach(SymptomCategory.allCases, id: \.self) { category in
                            CategoryFilterButton(
                                title: category.rawValue,
                                isSelected: selectedCategory == category,
                                color: colorForCategory(category)
                            ) {
                                selectedCategory = selectedCategory == category ? nil : category
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            
            // Symptoms List
            List {
                ForEach(SymptomCategory.allCases, id: \.self) { category in
                    let categorySymptoms = filteredSymptoms.filter { $0.category == category }
                    
                    if !categorySymptoms.isEmpty {
                        Section(header: 
                            HStack {
                                Text(category.rawValue)
                                    .font(.headline)
                                    .foregroundColor(colorForCategory(category))
                                Spacer()
                                Text("\(categorySymptoms.filter { $0.isPresent }.count)/\(categorySymptoms.count)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        ) {
                            ForEach(categorySymptoms.indices, id: \.self) { index in
                                let symptomIndex = symptoms.firstIndex(where: { $0.id == categorySymptoms[index].id })!
                                SymptomRowView(symptom: $symptoms[symptomIndex])
                            }
                        }
                    }
                }
            }
            .listStyle(PlainListStyle())
        }
        .navigationBarHidden(true)
    }
    
    private func colorForCategory(_ category: SymptomCategory) -> Color {
        switch category {
        case .motor: return .blue
        case .cognitive: return .purple
        case .behavioral: return .orange
        case .autonomic: return .red
        case .oculomotor: return .green
        case .speech: return .pink
        case .other: return .gray
        }
    }
}

struct CategoryFilterButton: View {
    let title: String
    let isSelected: Bool
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? color : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(16)
        }
    }
}

struct SymptomRowView: View {
    @Binding var symptom: Symptom
    @State private var showingOnsetPicker = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                // Symptom toggle
                HStack {
                    Image(systemName: symptom.isPresent ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(symptom.isPresent ? .green : .gray)
                        .font(.title2)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(symptom.displayName)
                            .font(.body)
                            .fontWeight(.medium)
                        
                        if symptom.isPresent {
                            Text("Onset: \(symptom.onsetYears == 0 ? "At diagnosis" : String(format: "%.0f years", symptom.onsetYears))")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Spacer()
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) {
                        symptom.isPresent.toggle()
                        if symptom.isPresent && symptom.onsetYears == 0 {
                            showingOnsetPicker = true
                        }
                    }
                }
                
                // Onset timing button
                if symptom.isPresent {
                    Button(action: { showingOnsetPicker = true }) {
                        Image(systemName: "clock")
                            .foregroundColor(.blue)
                            .font(.body)
                    }
                }
            }
        }
        .padding(.vertical, 4)
        .sheet(isPresented: $showingOnsetPicker) {
            OnsetTimingView(symptom: $symptom, isPresented: $showingOnsetPicker)
        }
    }
}

struct OnsetTimingView: View {
    @Binding var symptom: Symptom
    @Binding var isPresented: Bool
    @State private var tempOnsetYears: Double = 0
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {
                Text("When did '\(symptom.displayName)' first appear?")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .padding(.top)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Time from symptom onset:")
                        .font(.headline)
                    
                    VStack(spacing: 8) {
                        HStack {
                            Text(tempOnsetYears == 0 ? "At diagnosis (0 years)" : String(format: "%.1f years after onset", tempOnsetYears))
                                .font(.body)
                            Spacer()
                        }
                        
                        Slider(value: $tempOnsetYears, in: 0...10, step: 0.5)
                            .accentColor(.blue)
                        
                        HStack {
                            Text("At diagnosis")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("10 years later")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                Text("Tip: Earlier symptom onset timing can be crucial for differential diagnosis.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(8)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Onset Timing")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        symptom.onsetYears = tempOnsetYears
                        isPresented = false
                    }
                    .font(.headline)
                }
            }
        }
        .onAppear {
            tempOnsetYears = symptom.onsetYears
        }
    }
}

#Preview {
    SymptomsView(symptoms: .constant(Symptom.sampleSymptoms))
}