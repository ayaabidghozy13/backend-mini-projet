package pharmacie.dto;
import lombok.Data;
@Data
public class LigneDTO {
    private Integer id;
    private MedicamentDTO medicament;
    private Integer quantite;
}
