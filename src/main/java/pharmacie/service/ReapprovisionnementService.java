package pharmacie.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import pharmacie.dao.MedicamentRepository;
import pharmacie.entity.Fournisseur;
import pharmacie.entity.Medicament;

@Service
public class ReapprovisionnementService {

    private final MedicamentRepository medicamentRepository;

    @Autowired
    private JavaMailSender mailSender;

    private static final String MON_EMAIL = "ayaabidghozy13@gmail.com";

    public ReapprovisionnementService(MedicamentRepository medicamentRepository) {
        this.medicamentRepository = medicamentRepository;
    }

    @Transactional
    public String processReapprovisionnement() {
        List<Medicament> tousMedicaments = medicamentRepository.findAll();
        List<Medicament> aReappro = new ArrayList<>();

        for (Medicament m : tousMedicaments) {
            if (m.getNiveauDeReappro() != null && m.getUnitesEnStock() != null) {
                if (m.getUnitesEnStock() < m.getNiveauDeReappro()) {
                    aReappro.add(m);
                }
            }
        }

        if (aReappro.isEmpty()) {
            return "✅ Aucun médicament sous le seuil de réapprovisionnement.";
        }

        Map<Fournisseur, List<Medicament>> parFournisseur = new HashMap<>();
        for (Medicament m : aReappro) {
            Set<Fournisseur> fournisseurs = m.getCategorie().getFournisseurs();
            if (fournisseurs != null && !fournisseurs.isEmpty()) {
                for (Fournisseur f : fournisseurs) {
                    parFournisseur.computeIfAbsent(f, k -> new ArrayList<>()).add(m);
                }
            }
        }

        int nbMails = 0;
        for (Map.Entry<Fournisseur, List<Medicament>> entry : parFournisseur.entrySet()) {
            try {
                envoyerVraiMail(entry.getKey(), entry.getValue());
                nbMails++;
            } catch (Exception e) {
                System.err.println("❌ Erreur SMTP : " + e.getMessage());
            }
        }

        return "🚀 Succès ! " + nbMails + " alerte(s) envoyée(s) à Aya.";
    }

    private void envoyerVraiMail(Fournisseur f, List<Medicament> items) {
        SimpleMailMessage message = new SimpleMailMessage();

        message.setFrom(MON_EMAIL);
        message.setTo(MON_EMAIL);
        message.setSubject("🚨 ALERTE STOCK : Commande pour " + f.getNom());

        StringBuilder corps = new StringBuilder();
        // Modification demandée : Bonjour personnalisé
        corps.append("Bonjour Aya, 👋\n\n");
        corps.append("⚠️ Le système a détecté un stock critique pour le fournisseur : ").append(f.getNom()).append("\n");
        corps.append("Voici les produits à commander immédiatement : \n");
        corps.append("--------------------------------------------------\n");

        for (Medicament m : items) {
            corps.append("📦 ").append(m.getNom()).append("\n")
                 .append("   🔹 Référence : ").append(m.getReference()).append("\n")
                 .append("   ⚠️ Stock : ").append(m.getUnitesEnStock()).append(" (Seuil : ").append(m.getNiveauDeReappro()).append(")\n")
                 .append("--------------------------------------------------\n");
        }

        corps.append("\nCordialement,\n\n");
        corps.append("✨ Eya Abid Ghozzi\n");
        corps.append("📍 Responsable Logistique - Pharmacie Centrale");

        message.setText(corps.toString());

        mailSender.send(message);
        System.out.println("LOG: 📧 Mail envoyé à Aya pour le fournisseur " + f.getNom());
    }
}
