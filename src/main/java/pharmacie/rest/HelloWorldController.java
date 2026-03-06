package pharmacie.rest;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Le "Hello World" des contrôleurs REST
 */
@RestController
@RequestMapping("/api/hello")

public class HelloWorldController {

    @GetMapping("/sayHello")
    public String helloWorld() {
        return "Hello World";
    }
}
