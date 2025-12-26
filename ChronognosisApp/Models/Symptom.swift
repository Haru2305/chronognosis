import Foundation

// MARK: - Symptom Model
struct Symptom: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let displayName: String
    let category: SymptomCategory
    var isPresent: Bool = false
    var onsetYears: Double = 0.0
    
    init(name: String, displayName: String, category: SymptomCategory) {
        self.name = name
        self.displayName = displayName
        self.category = category
    }
}

// MARK: - Symptom Categories
enum SymptomCategory: String, CaseIterable {
    case motor = "Motor Symptoms"
    case cognitive = "Cognitive Symptoms"
    case behavioral = "Behavioral/Psychiatric"
    case autonomic = "Autonomic Dysfunction"
    case oculomotor = "Eye Movement"
    case speech = "Speech/Language"
    case other = "Other Symptoms"
    
    var color: String {
        switch self {
        case .motor: return "blue"
        case .cognitive: return "purple"
        case .behavioral: return "orange"
        case .autonomic: return "red"
        case .oculomotor: return "green"
        case .speech: return "pink"
        case .other: return "gray"
        }
    }
}

// MARK: - Diagnosis Result
struct DiagnosisResult: Identifiable {
    let id = UUID()
    let name: String
    let fullName: String
    let probability: Double
    let description: String
    
    var probabilityPercentage: String {
        return String(format: "%.1f%%", probability * 100)
    }
}

// MARK: - Sample Symptoms Data
extension Symptom {
    static let sampleSymptoms: [Symptom] = [
        // Motor Symptoms
        Symptom(name: "rigidity_onset", displayName: "Rigidity", category: .motor),
        Symptom(name: "tremor_onset", displayName: "Tremor", category: .motor),
        Symptom(name: "bradykinesia_onset", displayName: "Bradykinesia", category: .motor),
        Symptom(name: "slow_movement_onset", displayName: "Slow Movement", category: .motor),
        Symptom(name: "decreased_arm_swing_onset", displayName: "Decreased Arm Swing", category: .motor),
        Symptom(name: "gait_freezing_onset", displayName: "Gait Freezing", category: .motor),
        Symptom(name: "shuffling_gait_onset", displayName: "Shuffling Gait", category: .motor),
        Symptom(name: "festinating_gait_onset", displayName: "Festinating Gait", category: .motor),
        Symptom(name: "the_fact_patient_fell__not_risk_of_fall_onset", displayName: "Falls", category: .motor),
        Symptom(name: "early_falls_onset", displayName: "Early Falls", category: .motor),
        Symptom(name: "imbalance_onset", displayName: "Imbalance", category: .motor),
        
        // Cognitive Symptoms
        Symptom(name: "memory_loss__deficit_onset", displayName: "Memory Loss", category: .cognitive),
        Symptom(name: "dysorientation_onset", displayName: "Disorientation", category: .cognitive),
        Symptom(name: "word_finding_difficulty_onset", displayName: "Word Finding Difficulty", category: .cognitive),
        Symptom(name: "abnormal_clock_test_onset", displayName: "Abnormal Clock Test", category: .cognitive),
        Symptom(name: "dysececutive_syndrome_onset", displayName: "Executive Dysfunction", category: .cognitive),
        
        // Behavioral/Psychiatric
        Symptom(name: "hallucinations_onset", displayName: "Hallucinations", category: .behavioral),
        Symptom(name: "visual_hallucinations_onset", displayName: "Visual Hallucinations", category: .behavioral),
        Symptom(name: "paranoid_delusions_onset", displayName: "Paranoid Delusions", category: .behavioral),
        Symptom(name: "apathy_onset", displayName: "Apathy", category: .behavioral),
        Symptom(name: "change_in_personality_onset", displayName: "Personality Change", category: .behavioral),
        Symptom(name: "disinhibition_onset", displayName: "Disinhibition", category: .behavioral),
        
        // Autonomic Dysfunction
        Symptom(name: "urinary_dysfunction_onset", displayName: "Urinary Dysfunction", category: .autonomic),
        Symptom(name: "urinary_incontinence_onset", displayName: "Urinary Incontinence", category: .autonomic),
        Symptom(name: "orthostatic_hypotension_onset", displayName: "Orthostatic Hypotension", category: .autonomic),
        Symptom(name: "lightheaded_dizziness_onset", displayName: "Lightheadedness/Dizziness", category: .autonomic),
        Symptom(name: "erectile_dysfunction__ED__onset", displayName: "Erectile Dysfunction", category: .autonomic),
        
        // Eye Movement
        Symptom(name: "restricted_eye_movement_gaze_palsy_onset", displayName: "Restricted Eye Movement", category: .oculomotor),
        Symptom(name: "vertical_hypometric_saccades_onset", displayName: "Vertical Hypometric Saccades", category: .oculomotor),
        Symptom(name: "downgaze_palsy_onset", displayName: "Downgaze Palsy", category: .oculomotor),
        Symptom(name: "slow_saccades_onset", displayName: "Slow Saccades", category: .oculomotor),
        
        // Speech/Language
        Symptom(name: "dysarthria_onset", displayName: "Dysarthria", category: .speech),
        Symptom(name: "aphasia_primary_progressive_aphasia__PPA__onset", displayName: "Primary Progressive Aphasia", category: .speech),
        Symptom(name: "swallowing_difficulty_onset", displayName: "Swallowing Difficulty", category: .speech),
        
        // Other
        Symptom(name: "REM_sleep_behavior_disorder__RBD__onset", displayName: "REM Sleep Behavior Disorder", category: .other),
        Symptom(name: "hyposmia_onset", displayName: "Hyposmia", category: .other),
        Symptom(name: "loss_of_smell_onset", displayName: "Loss of Smell", category: .other)
    ]
}