package cl.oursour.ms_usuarios.service;

import cl.oursour.ms_usuarios.model.Usuario;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.JwtException;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;

import java.time.LocalDateTime;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class JwtServiceTest {

    private static final String SECRETO = "clave-de-prueba-de-al-menos-32-caracteres-para-hs256";

    @Test
    void elTokenLlevaIdRolYEmail() {
        JwtService jwt = new JwtService(SECRETO, 60_000);

        Claims claims = jwt.validar(jwt.generarToken(usuario()));

        assertThat(claims.getSubject()).isEqualTo("consumidor@oursour.cl");
        assertThat(claims.get(JwtService.CLAIM_USER_ID, Long.class)).isEqualTo(1L);
        assertThat(claims.get(JwtService.CLAIM_ROL, String.class)).isEqualTo("CONSUMIDOR");
    }

    @Test
    void unTokenFirmadoConOtraClaveNoEsValido() {
        String token = new JwtService("otra-clave-distinta-de-al-menos-32-caracteres-xx", 60_000).generarToken(usuario());

        assertThatThrownBy(() -> new JwtService(SECRETO, 60_000).validar(token))
                .isInstanceOf(JwtException.class);
    }

    @Test
    void unTokenExpiradoNoEsValido() {
        JwtService jwt = new JwtService(SECRETO, -1_000);

        String token = jwt.generarToken(usuario());

        assertThatThrownBy(() -> jwt.validar(token)).isInstanceOf(JwtException.class);
    }

    private Usuario usuario() {
        Usuario u = new Usuario("Felipe", "consumidor@oursour.cl", "hash", Usuario.Rol.CONSUMIDOR, LocalDateTime.now());
        ReflectionTestUtils.setField(u, "idUsuario", 1L);
        return u;
    }
}
