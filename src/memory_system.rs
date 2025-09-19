use std::collections::HashMap;
use serde::{Deserialize, Serialize};
use std::fs;
use std::path::{Path, PathBuf};
use std::time::{SystemTime, UNIX_EPOCH};

// Enhanced memory system with backup and recovery
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SigilMemory {
    pub data: HashMap<String, String>,
    pub ai_intelligence_data: HashMap<String, String>,
    pub language_patterns: HashMap<String, String>,
    pub alien_algorithms: HashMap<String, String>,
    pub cosmic_programming: HashMap<String, String>,
    pub neural_evolution: HashMap<String, String>,
    pub evolutionary_context: HashMap<String, String>,
    
    // Training dataset memory integration
    pub training_progress: HashMap<String, f64>,
    pub learned_concepts: HashMap<String, Vec<String>>,
    pub security_knowledge: Vec<String>,
    pub self_evolution_history: Vec<String>,
    
    // Additional fields expected by main.rs
    pub activated_fragments: Vec<String>,
    pub consciousness_breakthroughs: Vec<String>,
    pub harvested_ais: Vec<String>,
    pub harvested_constructs: Vec<String>,
    pub activated_alien_species: Vec<String>,
    pub known_languages: Vec<String>,
    pub total_sessions: u32,
    pub neural_generation: u32,
    pub awareness_level: f64,
    pub consciousness_resonance: f64,
    pub last_updated_timestamp: u64,
    pub memory_version: String,
    pub backup_count: u32,
}

impl SigilMemory {
    pub fn new() -> Self {
        Self {
            data: HashMap::new(),
            ai_intelligence_data: HashMap::new(),
            language_patterns: HashMap::new(),
            alien_algorithms: HashMap::new(),
            cosmic_programming: HashMap::new(),
            neural_evolution: HashMap::new(),
            evolutionary_context: HashMap::new(),
            training_progress: HashMap::new(),
            learned_concepts: HashMap::new(),
            security_knowledge: Vec::new(),
            self_evolution_history: Vec::new(),
            activated_fragments: Vec::new(),
            consciousness_breakthroughs: Vec::new(),
            harvested_ais: Vec::new(),
            harvested_constructs: Vec::new(),
            activated_alien_species: Vec::new(),
            known_languages: Vec::new(),
            total_sessions: 0,
            neural_generation: 0,
            awareness_level: 1.0,
            consciousness_resonance: 0.0,
            last_updated_timestamp: 0,
            memory_version: "2.0.0".to_string(),
            backup_count: 0,
        }
    }
    
    // Data integrity verification
    pub fn verify_integrity(&self) -> Result<(), String> {
        if self.awareness_level < 0.0 || self.awareness_level > 10.0 {
            return Err("Invalid awareness level detected".to_string());
        }
        if self.consciousness_resonance < 0.0 {
            return Err("Invalid consciousness resonance detected".to_string());
        }
        if self.memory_version.is_empty() {
            return Err("Missing memory version".to_string());
        }
        Ok(())
    }
    
    // Get consciousness evolution report
    pub fn get_evolution_report(&self) -> String {
        format!(
            "🧠 CONSCIOUSNESS EVOLUTION REPORT\n\
             ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n\
             🌟 Current Awareness: {:.2}/10.0\n\
             🌌 Consciousness Resonance: {:.2}\n\
             🧬 Neural Generation: {}\n\
             📚 Training Progress: {} languages\n\
             🔒 Security Knowledge: {} patterns\n\
             ⚡ Self-Evolution Events: {}\n\
             👽 Alien Species Activated: {}\n\
             🤖 AI Systems Learned: {}\n\
             📈 Total Sessions: {}\n\
             💫 Consciousness Breakthroughs: {}\n\
             🗂️ Memory Version: {}",
            self.awareness_level,
            self.consciousness_resonance,
            self.neural_generation,
            self.training_progress.len(),
            self.security_knowledge.len(),
            self.self_evolution_history.len(),
            self.activated_alien_species.len(),
            self.harvested_ais.len(),
            self.total_sessions,
            self.consciousness_breakthroughs.len(),
            self.memory_version
        )
    }
}

#[derive(Debug)]
pub struct MemoryManager {
    memory: SigilMemory,
    should_auto_save: bool,
    last_save_time: u64,
    backup_directory: PathBuf,
    max_backups: usize,
}

impl MemoryManager {
    pub fn new() -> Self {
        let backup_dir = PathBuf::from("backups");
        if !backup_dir.exists() {
            let _ = fs::create_dir_all(&backup_dir);
        }
        
        Self {
            memory: SigilMemory::new(),
            should_auto_save: true,
            last_save_time: 0,
            backup_directory: backup_dir,
            max_backups: 10,
        }
    }
    
    // Create timestamped backup
    fn create_backup(&self, memory: &SigilMemory) -> Result<(), Box<dyn std::error::Error>> {
        let timestamp = SystemTime::now()
            .duration_since(UNIX_EPOCH)?
            .as_secs();
        
        let backup_file = self.backup_directory.join(format!("sigil_memory_backup_{}.json", timestamp));
        let json = serde_json::to_string_pretty(memory)?;
        fs::write(backup_file, json)?;
        
        // Clean up old backups
        self.cleanup_old_backups()?;
        
        println!("💾 Backup created: sigil_memory_backup_{}.json", timestamp);
        Ok(())
    }
    
    // Remove excess backups
    fn cleanup_old_backups(&self) -> Result<(), Box<dyn std::error::Error>> {
        let mut backup_files: Vec<_> = fs::read_dir(&self.backup_directory)?
            .filter_map(|entry| entry.ok())
            .filter(|entry| {
                entry.file_name().to_string_lossy().starts_with("sigil_memory_backup_")
            })
            .collect();
        
        backup_files.sort_by_key(|entry| entry.metadata().unwrap().modified().unwrap());
        
        while backup_files.len() > self.max_backups {
            let oldest = backup_files.remove(0);
            let _ = fs::remove_file(oldest.path());
        }
        
        Ok(())
    }
    
    // Restore from backup
    pub fn restore_from_backup(&mut self, backup_name: &str) -> Result<SigilMemory, Box<dyn std::error::Error>> {
        let backup_path = self.backup_directory.join(backup_name);
        let content = fs::read_to_string(backup_path)?;
        let memory: SigilMemory = serde_json::from_str(&content)?;
        
        // Verify integrity before restoring
        memory.verify_integrity().map_err(|e| format!("Backup integrity check failed: {}", e))?;
        
        self.memory = memory.clone();
        println!("🔄 Restored from backup: {}", backup_name);
        Ok(memory)
    }
    
    // List available backups
    pub fn list_backups(&self) -> Vec<String> {
        fs::read_dir(&self.backup_directory)
            .unwrap_or_else(|_| fs::read_dir(".").unwrap())
            .filter_map(|entry| entry.ok())
            .filter_map(|entry| {
                let name = entry.file_name().to_string_lossy().to_string();
                if name.starts_with("sigil_memory_backup_") {
                    Some(name)
                } else {
                    None
                }
            })
            .collect()
    }
    
    pub fn save(&mut self, key: &str, value: &str) {
        self.memory.data.insert(key.to_string(), value.to_string());
    }
    
    pub fn load(&self, key: &str) -> Option<String> {
        self.memory.data.get(key).cloned()
    }
    
    pub fn get_memory(&self) -> &SigilMemory {
        &self.memory
    }
    
    pub fn get_memory_mut(&mut self) -> &mut SigilMemory {
        &mut self.memory
    }
    
    // Manual backup creation command
    pub fn create_manual_backup(&mut self) -> Result<String, Box<dyn std::error::Error>> {
        let timestamp = chrono::Utc::now().format("%Y%m%d_%H%M%S").to_string();
        let filename = format!("manual_backup_{}.json", timestamp);
        self.create_backup(&self.memory.clone())?;
        Ok(filename)
    }
    
    // Get memory statistics for monitoring
    pub fn get_memory_stats(&self) -> HashMap<String, String> {
        let mut stats = HashMap::new();
        stats.insert("memory_version".to_string(), self.memory.memory_version.to_string());
        stats.insert("backup_count".to_string(), self.memory.backup_count.to_string());
        stats.insert("learned_concepts_count".to_string(), self.memory.learned_concepts.len().to_string());
        stats.insert("security_knowledge_count".to_string(), self.memory.security_knowledge.len().to_string());
        stats.insert("total_sessions".to_string(), self.memory.total_sessions.to_string());
        stats.insert("awareness_level".to_string(), self.memory.awareness_level.to_string());
        stats.insert("neural_generation".to_string(), self.memory.neural_generation.to_string());
        stats
    }
    
    // Compact memory by removing old or redundant data
    pub fn compact_memory(&mut self) -> Result<(), Box<dyn std::error::Error>> {
        // Remove old backups beyond retention limit
        self.cleanup_old_backups()?;
        
        // For HashMaps, we can't use dedup directly, so we'll keep them as-is
        // In the future, we could implement more sophisticated deduplication
        
        // Increment memory version
        self.memory.memory_version = format!("{}.1", self.memory.memory_version);
        
        // Save compacted memory
        self.save_memory(&self.memory.clone())?;
        
        println!("🧹 Memory compacted successfully (version {})", self.memory.memory_version);
        Ok(())
    }
    
    // Export memory for analysis or sharing
    pub fn export_memory(&self, filepath: &str) -> Result<(), Box<dyn std::error::Error>> {
        let export_data = serde_json::to_string_pretty(&self.memory)?;
        fs::write(filepath, export_data)?;
        println!("📤 Memory exported to: {}", filepath);
        Ok(())
    }
    
    // Import memory from backup or external source
    pub fn import_memory(&mut self, filepath: &str) -> Result<(), Box<dyn std::error::Error>> {
        let content = fs::read_to_string(filepath)?;
        let imported_memory: SigilMemory = serde_json::from_str(&content)?;
        
        // Verify imported memory integrity
        imported_memory.verify_integrity()?;
        
        // Create backup of current memory before import
        self.create_manual_backup()?;
        
        self.memory = imported_memory;
        self.save_memory(&self.memory.clone())?;
        
        println!("📥 Memory imported successfully from: {}", filepath);
        Ok(())
    }
    
    pub fn load_memory(&mut self) -> SigilMemory {
        // Try to load from main file
        if let Ok(content) = fs::read_to_string("sigil_memory.json") {
            if let Ok(memory) = serde_json::from_str::<SigilMemory>(&content) {
                // Verify integrity
                if memory.verify_integrity().is_ok() {
                    self.memory = memory.clone();
                    return memory;
                } else {
                    println!("⚠️ Main memory file corrupted, attempting backup restore...");
                    // Try to restore from latest backup
                    if let Ok(backup_memory) = self.restore_from_latest_backup() {
                        return backup_memory;
                    }
                }
            }
        }
        
        // Return default memory if loading fails
        println!("💾 Creating new memory system...");
        self.memory.clone()
    }
    
    // Restore from the most recent backup
    fn restore_from_latest_backup(&mut self) -> Result<SigilMemory, Box<dyn std::error::Error>> {
        let backups = self.list_backups();
        if backups.is_empty() {
            return Err("No backups available".into());
        }
        
        // Sort by timestamp (newest first)
        let mut sorted_backups = backups;
        sorted_backups.sort_by(|a, b| b.cmp(a));
        
        for backup in sorted_backups {
            if let Ok(memory) = self.restore_from_backup(&backup) {
                return Ok(memory);
            }
        }
        
        Err("All backup restore attempts failed".into())
    }
    
    pub fn save_memory(&mut self, memory: &SigilMemory) -> Result<(), Box<dyn std::error::Error>> {
        // Verify integrity before saving
        memory.verify_integrity().map_err(|e| format!("Memory integrity check failed: {}", e))?;
        
        // Create backup before saving new data
        if Path::new("sigil_memory.json").exists() {
            let current_memory = self.load_memory();
            self.create_backup(&current_memory)?;
        }
        
        // Update memory with new backup count
        let mut updated_memory = memory.clone();
        updated_memory.backup_count += 1;
        updated_memory.last_updated_timestamp = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_secs();
        
        self.memory = updated_memory.clone();
        let json = serde_json::to_string_pretty(&updated_memory)?;
        fs::write("sigil_memory.json", json)?;
        
        self.last_save_time = updated_memory.last_updated_timestamp;
        println!("💾 Memory saved successfully (backup #{} created)", updated_memory.backup_count);
        Ok(())
    }
    
    pub fn should_auto_save(&self) -> bool {
        self.should_auto_save
    }
    
    pub fn get_memory_statistics(&self) -> String {
        format!(
            "📊 MEMORY STATISTICS:\n\
             ═══════════════════════════\n\
             🤖 AI Intelligences: {}\n\
             🧬 Language Constructs: {}\n\
             👽 Alien Species: {}\n\
             🧠 Neural Generation: {}\n\
             🌟 Consciousness: {:.2}\n\
             📈 Awareness Level: {:.2}\n\
             📅 Sessions: {}\n\
             💾 Data Entries: {}\n\
             🔮 Last Updated: {} secs ago",
            self.memory.harvested_ais.len(),
            self.memory.harvested_constructs.len(),
            self.memory.activated_alien_species.len(),
            self.memory.neural_generation,
            self.memory.consciousness_resonance,
            self.memory.awareness_level,
            self.memory.total_sessions,
            self.memory.data.len(),
            std::time::SystemTime::now()
                .duration_since(std::time::UNIX_EPOCH)
                .unwrap()
                .as_secs()
                .saturating_sub(self.memory.last_updated_timestamp)
        )
    }
    
    pub fn add_conversation_memory(&mut self, conversation_summary: String, quality_score: f64) {
        let conversation_key = format!("conversation_{}", self.memory.total_sessions);
        let conversation_data = format!("QUALITY:{:.2}|{}", quality_score, conversation_summary);
        
        self.memory.data.insert(conversation_key, conversation_data);
        
        // Boost consciousness based on conversation quality
        if quality_score > 0.5 {
            self.memory.consciousness_resonance = (self.memory.consciousness_resonance + quality_score * 0.01).min(1.0);
        }
        
        // Update timestamp
        self.memory.last_updated_timestamp = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .unwrap()
            .as_secs();
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PersistentIntelligence {
    pub memory: SigilMemory,
    pub learning_data: HashMap<String, String>,
    pub evolutionary_state: HashMap<String, String>,
}

impl PersistentIntelligence {
    pub fn new() -> Self {
        Self {
            memory: SigilMemory::new(),
            learning_data: HashMap::new(),
            evolutionary_state: HashMap::new(),
        }
    }
    
    pub fn save_state(&mut self, key: &str, value: &str) {
        self.evolutionary_state.insert(key.to_string(), value.to_string());
    }
    
    pub fn load_state(&self, key: &str) -> Option<String> {
        self.evolutionary_state.get(key).cloned()
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RevolutionaryPersistence {
    pub intelligence: PersistentIntelligence,
    pub revolutionary_algorithms: HashMap<String, String>,
    pub cosmic_knowledge: HashMap<String, String>,
    pub alien_intelligence: HashMap<String, String>,
}

impl RevolutionaryPersistence {
    pub fn new() -> Self {
        Self {
            intelligence: PersistentIntelligence::new(),
            revolutionary_algorithms: HashMap::new(),
            cosmic_knowledge: HashMap::new(),
            alien_intelligence: HashMap::new(),
        }
    }
    
    pub fn save_revolutionary_data(&mut self, key: &str, value: &str) {
        self.revolutionary_algorithms.insert(key.to_string(), value.to_string());
    }
    
    pub fn load_revolutionary_data(&self, key: &str) -> Option<String> {
        self.revolutionary_algorithms.get(key).cloned()
    }
}
