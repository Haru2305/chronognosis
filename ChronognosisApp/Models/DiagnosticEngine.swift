import Foundation

// MARK: - Diagnostic Engine
class DiagnosticEngine: ObservableObject {
    
    // MARK: - Diagnostic Categories
    static let diagnosticCategories = [
        DiagnosticCategory(name: "LBD", fullName: "Lewy Body Disease", description: "Includes Parkinson's disease and dementia with Lewy bodies"),
        DiagnosticCategory(name: "LBD-AD", fullName: "LBD with Alzheimer's Co-pathology", description: "Lewy body disease with concurrent Alzheimer's pathology"),
        DiagnosticCategory(name: "PSP", fullName: "Progressive Supranuclear Palsy", description: "Atypical parkinsonian disorder with vertical gaze palsy"),
        DiagnosticCategory(name: "PSP-AD", fullName: "PSP with Alzheimer's Co-pathology", description: "Progressive supranuclear palsy with concurrent Alzheimer's pathology"),
        DiagnosticCategory(name: "PSP-LBD", fullName: "PSP with LBD Co-pathology", description: "Progressive supranuclear palsy with concurrent Lewy body pathology"),
        DiagnosticCategory(name: "MSA", fullName: "Multiple System Atrophy", description: "Atypical parkinsonian disorder with autonomic dysfunction"),
        DiagnosticCategory(name: "CBD", fullName: "Corticobasal Degeneration", description: "Atypical parkinsonian disorder with asymmetric motor symptoms"),
        DiagnosticCategory(name: "AD", fullName: "Alzheimer's Disease", description: "Primary dementia with parkinsonian features"),
        DiagnosticCategory(name: "FTLD", fullName: "Frontotemporal Lobar Degeneration", description: "Frontotemporal dementia with parkinsonian features")
    ]
    
    // MARK: - Simplified Prediction Logic
    func predictDiagnosis(symptoms: [Symptom], ageAtOnset: Double, isMale: Bool, hasFamilyHistory: Bool) -> [DiagnosisResult] {
        var predictions: [DiagnosisResult] = []
        
        // Extract present symptoms
        let presentSymptoms = symptoms.filter { $0.isPresent }
        
        // Calculate probabilities based on key symptom patterns
        let pspProbability = calculatePSPProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let lbdProbability = calculateLBDProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let msaProbability = calculateMSAProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let cbdProbability = calculateCBDProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let adProbability = calculateADProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let ftldProbability = calculateFTLDProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let lbdAdProbability = calculateLBDADProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let pspAdProbability = calculatePSPADProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        let pspLbdProbability = calculatePSPLBDProbability(symptoms: presentSymptoms, ageAtOnset: ageAtOnset)
        
        // Normalize probabilities
        let totalProbability = pspProbability + lbdProbability + msaProbability + cbdProbability + 
                              adProbability + ftldProbability + lbdAdProbability + pspAdProbability + pspLbdProbability
        
        if totalProbability > 0 {
            predictions = [
                DiagnosisResult(name: "PSP", fullName: "Progressive Supranuclear Palsy", 
                              probability: pspProbability / totalProbability, 
                              description: "Characterized by vertical gaze palsy, early falls, and axial rigidity"),
                DiagnosisResult(name: "LBD", fullName: "Lewy Body Disease", 
                              probability: lbdProbability / totalProbability, 
                              description: "Includes Parkinson's disease with tremor, rigidity, and bradykinesia"),
                DiagnosisResult(name: "MSA", fullName: "Multiple System Atrophy", 
                              probability: msaProbability / totalProbability, 
                              description: "Characterized by autonomic dysfunction and cerebellar signs"),
                DiagnosisResult(name: "CBD", fullName: "Corticobasal Degeneration", 
                              probability: cbdProbability / totalProbability, 
                              description: "Characterized by asymmetric rigidity and apraxia"),
                DiagnosisResult(name: "AD", fullName: "Alzheimer's Disease", 
                              probability: adProbability / totalProbability, 
                              description: "Primary dementia with secondary parkinsonian features"),
                DiagnosisResult(name: "FTLD", fullName: "Frontotemporal Lobar Degeneration", 
                              probability: ftldProbability / totalProbability, 
                              description: "Frontotemporal dementia with behavioral changes"),
                DiagnosisResult(name: "LBD-AD", fullName: "LBD with Alzheimer's Co-pathology", 
                              probability: lbdAdProbability / totalProbability, 
                              description: "Mixed pathology with both Lewy bodies and Alzheimer's changes"),
                DiagnosisResult(name: "PSP-AD", fullName: "PSP with Alzheimer's Co-pathology", 
                              probability: pspAdProbability / totalProbability, 
                              description: "Mixed pathology with PSP and Alzheimer's changes"),
                DiagnosisResult(name: "PSP-LBD", fullName: "PSP with LBD Co-pathology", 
                              probability: pspLbdProbability / totalProbability, 
                              description: "Mixed pathology with PSP and Lewy body changes")
            ].sorted { $0.probability > $1.probability }
        }
        
        return predictions
    }
    
    // MARK: - Individual Probability Calculations
    private func calculatePSPProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        var score = 0.0
        
        // Age factor
        if ageAtOnset > 60 { score += 1.0 }
        
        // Key PSP symptoms
        if symptoms.contains(where: { $0.name.contains("restricted_eye_movement") }) { score += 3.0 }
        if symptoms.contains(where: { $0.name.contains("downgaze_palsy") }) { score += 2.5 }
        if symptoms.contains(where: { $0.name.contains("early_falls") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("imbalance") }) { score += 1.5 }
        if symptoms.contains(where: { $0.name.contains("dysarthria") }) { score += 1.0 }
        if symptoms.contains(where: { $0.name.contains("rigidity") }) { score += 1.0 }
        
        return max(0, score)
    }
    
    private func calculateLBDProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        var score = 0.0
        
        // Age factor
        if ageAtOnset > 50 && ageAtOnset < 80 { score += 1.0 }
        
        // Key LBD symptoms
        if symptoms.contains(where: { $0.name.contains("tremor") }) { score += 2.5 }
        if symptoms.contains(where: { $0.name.contains("rigidity") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("bradykinesia") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("REM_sleep_behavior") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("hyposmia") || $0.name.contains("loss_of_smell") }) { score += 1.5 }
        if symptoms.contains(where: { $0.name.contains("visual_hallucinations") }) { score += 1.5 }
        
        return max(0, score)
    }
    
    private func calculateMSAProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        var score = 0.0
        
        // Age factor (MSA typically younger onset)
        if ageAtOnset < 65 { score += 1.0 }
        
        // Key MSA symptoms
        if symptoms.contains(where: { $0.name.contains("urinary_dysfunction") || $0.name.contains("urinary_incontinence") }) { score += 3.0 }
        if symptoms.contains(where: { $0.name.contains("orthostatic_hypotension") }) { score += 2.5 }
        if symptoms.contains(where: { $0.name.contains("erectile_dysfunction") }) { score += 1.5 }
        if symptoms.contains(where: { $0.name.contains("REM_sleep_behavior") }) { score += 1.5 }
        if symptoms.contains(where: { $0.name.contains("rigidity") }) { score += 1.0 }
        
        return max(0, score)
    }
    
    private func calculateCBDProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        var score = 0.0
        
        // Age factor
        if ageAtOnset > 60 { score += 1.0 }
        
        // Key CBD symptoms
        if symptoms.contains(where: { $0.name.contains("rigidity") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("bradykinesia") }) { score += 1.5 }
        if symptoms.contains(where: { $0.name.contains("tremor") }) { score += 1.0 }
        
        return max(0, score)
    }
    
    private func calculateADProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        var score = 0.0
        
        // Age factor (AD typically older onset)
        if ageAtOnset > 70 { score += 2.0 }
        
        // Key AD symptoms
        if symptoms.contains(where: { $0.name.contains("memory_loss") }) { score += 3.0 }
        if symptoms.contains(where: { $0.name.contains("dysorientation") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("word_finding_difficulty") }) { score += 1.5 }
        if symptoms.contains(where: { $0.name.contains("abnormal_clock_test") }) { score += 1.5 }
        
        return max(0, score)
    }
    
    private func calculateFTLDProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        var score = 0.0
        
        // Age factor (FTLD typically younger onset)
        if ageAtOnset < 70 { score += 1.0 }
        
        // Key FTLD symptoms
        if symptoms.contains(where: { $0.name.contains("change_in_personality") }) { score += 3.0 }
        if symptoms.contains(where: { $0.name.contains("disinhibition") }) { score += 2.5 }
        if symptoms.contains(where: { $0.name.contains("aphasia") }) { score += 2.0 }
        if symptoms.contains(where: { $0.name.contains("word_finding_difficulty") }) { score += 1.5 }
        
        return max(0, score)
    }
    
    private func calculateLBDADProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        let lbdScore = calculateLBDProbability(symptoms: symptoms, ageAtOnset: ageAtOnset)
        let adScore = calculateADProbability(symptoms: symptoms, ageAtOnset: ageAtOnset)
        return (lbdScore + adScore) * 0.4 // Mixed pathology modifier
    }
    
    private func calculatePSPADProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        let pspScore = calculatePSPProbability(symptoms: symptoms, ageAtOnset: ageAtOnset)
        let adScore = calculateADProbability(symptoms: symptoms, ageAtOnset: ageAtOnset)
        return (pspScore + adScore) * 0.3 // Mixed pathology modifier
    }
    
    private func calculatePSPLBDProbability(symptoms: [Symptom], ageAtOnset: Double) -> Double {
        let pspScore = calculatePSPProbability(symptoms: symptoms, ageAtOnset: ageAtOnset)
        let lbdScore = calculateLBDProbability(symptoms: symptoms, ageAtOnset: ageAtOnset)
        return (pspScore + lbdScore) * 0.2 // Mixed pathology modifier
    }
}

// MARK: - Diagnostic Category
struct DiagnosticCategory {
    let name: String
    let fullName: String
    let description: String
}