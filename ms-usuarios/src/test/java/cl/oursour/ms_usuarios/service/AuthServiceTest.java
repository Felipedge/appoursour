package cl.oursour.ms_usuarios.service;

import cl.oursour.ms_usuarios.dto.AuthResponse;
import cl.oursour.ms_usuarios.dto.LoginRequest;
import cl.oursour.ms_usuarios.dto.RegisterRequest;
import cl.oursour.ms_usuarios.model.Usuario;
import cl.oursour.ms_usuarios.repository.UsuarioRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class AuthServiceTest {

    private static final String SECRETO = "clave-de-prueba-de-al-menos-32-caracteres-para-hs256";

    @Mock
    private UsuarioRepository usuarioRepository;

    private final PasswordEncoder passwordEncoder = new BCryptPasswordEncoder();
    private JwtService jwtService;
    private AuthService service;

    @BeforeEach
    void setUp() {
        jwtService = new JwtService(SECRETO, 60_000);
        service = new AuthService(usuarioRepository, passwordEncoder, jwtService);
    }

    @Test
    void registrarGuardaConsumidorConClaveEncriptadaYDevuelveToken() {
        when(usuarioRepository.existsByEmail("nuevo@correo.cl")).thenReturn(false);
        when(usuarioRepository.save(any(Usuario.class))).thenAnswer(inv -> {
            Usuario u = inv.getArgument(0);
            ReflectionTestUtils.setField(u, "idUsuario", 10L);
            return u;
        });

        AuthResponse respuesta = service.registrar(new RegisterRequest("  Camila  ", " Nuevo@Correo.cl ", "12345678"));

        ArgumentCaptor<Usuario> guardado = ArgumentCaptor.forClass(Usuario.class);
        verify(usuarioRepository).save(guardado.capture());
        assertThat(guardado.getValue().getEmail()).isEqualTo("nuevo@correo.cl");
        assertThat(guardado.getValue().getNombre()).isEqualTo("Camila");
        assertThat(guardado.getValue().getPassword()).isNotEqualTo("12345678");
        assertThat(passwordEncoder.matches("12345678", guardado.getValue().getPassword())).isTrue();
        assertThat(respuesta.usuario().rol()).isEqualTo("CONSUMIDOR");
        assertThat(respuesta.tipo()).isEqualTo("Bearer");
        assertThat(jwtService.validar(respuesta.token()).get(JwtService.CLAIM_USER_ID, Long.class)).isEqualTo(10L);
    }

    @Test
    void registrarConEmailRepetidoResponde409() {
        when(usuarioRepository.existsByEmail("admin@oursour.cl")).thenReturn(true);

        assertThatThrownBy(() -> service.registrar(new RegisterRequest("Otro", "admin@oursour.cl", "12345678")))
                .isInstanceOf(ResponseStatusException.class)
                .satisfies(ex -> assertThat(((ResponseStatusException) ex).getStatusCode()).isEqualTo(HttpStatus.CONFLICT));
        verify(usuarioRepository, never()).save(any());
    }

    @Test
    void loginCorrectoDevuelveTokenConElRol() {
        Usuario admin = usuario(2L, "admin@oursour.cl", "12345678", Usuario.Rol.ADMIN);
        when(usuarioRepository.findByEmail("admin@oursour.cl")).thenReturn(Optional.of(admin));

        AuthResponse respuesta = service.login(new LoginRequest("ADMIN@oursour.cl", "12345678"));

        assertThat(respuesta.usuario().idUsuario()).isEqualTo(2L);
        assertThat(jwtService.validar(respuesta.token()).get(JwtService.CLAIM_ROL, String.class)).isEqualTo("ADMIN");
    }

    @Test
    void loginConClaveIncorrectaResponde401() {
        Usuario consumidor = usuario(1L, "consumidor@oursour.cl", "12345678", Usuario.Rol.CONSUMIDOR);
        when(usuarioRepository.findByEmail("consumidor@oursour.cl")).thenReturn(Optional.of(consumidor));

        assertThatThrownBy(() -> service.login(new LoginRequest("consumidor@oursour.cl", "otraclave")))
                .isInstanceOf(ResponseStatusException.class)
                .satisfies(ex -> assertThat(((ResponseStatusException) ex).getStatusCode()).isEqualTo(HttpStatus.UNAUTHORIZED));
    }

    @Test
    void loginConEmailInexistenteResponde401() {
        when(usuarioRepository.findByEmail("nadie@correo.cl")).thenReturn(Optional.empty());

        assertThatThrownBy(() -> service.login(new LoginRequest("nadie@correo.cl", "12345678")))
                .isInstanceOf(ResponseStatusException.class)
                .satisfies(ex -> assertThat(((ResponseStatusException) ex).getStatusCode()).isEqualTo(HttpStatus.UNAUTHORIZED));
    }

    @Test
    void listarUsuariosNoExponeLaClave() {
        when(usuarioRepository.findAllByOrderByIdUsuarioAsc()).thenReturn(List.of(
                usuario(1L, "consumidor@oursour.cl", "12345678", Usuario.Rol.CONSUMIDOR),
                usuario(2L, "admin@oursour.cl", "12345678", Usuario.Rol.ADMIN)));

        List<AuthResponse.DatosUsuario> lista = service.listarUsuarios();

        assertThat(lista).extracting(AuthResponse.DatosUsuario::email)
                .containsExactly("consumidor@oursour.cl", "admin@oursour.cl");
        assertThat(lista).extracting(AuthResponse.DatosUsuario::rol).containsExactly("CONSUMIDOR", "ADMIN");
    }

    private Usuario usuario(Long id, String email, String clave, Usuario.Rol rol) {
        Usuario u = new Usuario("Prueba", email, passwordEncoder.encode(clave), rol, LocalDateTime.now());
        ReflectionTestUtils.setField(u, "idUsuario", id);
        return u;
    }
}
