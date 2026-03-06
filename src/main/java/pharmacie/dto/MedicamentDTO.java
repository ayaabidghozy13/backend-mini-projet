package pharmacie.dto;
import lombok.Data;
@Data
public class MedicamentDTO {
    private Integer reference;
    private String nom;
    private Integer prixUnitaire;
}
