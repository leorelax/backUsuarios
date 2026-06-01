package usuarios;

import com.intuit.karate.junit5.Karate;

// Runner principal — ejecuta todos los feature files de la carpeta usuarios
public class UsuariosRunner {

    @Karate.Test
    public Karate testUsuarios() {
        return Karate.run("classpath:usuarios")
                .relativeTo(getClass());
    }
}