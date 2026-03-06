package pharmacie.dao;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

/**
 * On définit une projection pour transmettre des informations sur une commande et ses lignes de commande.
 */
public interface CommandeProjection {
    Integer getNumero();
    LocalDate getSaisiele();
    interface ClientProjection {
        String getSociete();
        String getContact();
    }

    ClientProjection getClient();
    interface LigneProjection {
        Integer getQuantite();
        ProduitProjection getProduit();
    }

    List<LigneProjection> getLignes();

    interface ProduitProjection {
        String getNom();
        BigDecimal getPrixUnitaire();
    }
}
