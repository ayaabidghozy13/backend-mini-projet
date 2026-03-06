package pharmacie.rest;

import org.springframework.lang.NonNull;
import org.springframework.web.bind.annotation.*;

import pharmacie.entity.Commande;
import pharmacie.service.CommandeService;

@RestController
@RequestMapping("/api/bad/commandes")
public class BadCommandeController {
    private final CommandeService commandeService;

    public BadCommandeController(CommandeService commandeService) {
        this.commandeService = commandeService;
    }

    @GetMapping("ajouterPour/{codeDispensaire}")
    public Commande ajouter(@PathVariable @NonNull String codeDispensaire) {
        return commandeService.creerCommande(codeDispensaire);
    }
}
