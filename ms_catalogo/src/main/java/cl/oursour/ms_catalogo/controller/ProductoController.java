package cl.oursour.ms_catalogo.controller;

import cl.oursour.ms_catalogo.dto.ProductoRequest;
import cl.oursour.ms_catalogo.dto.ProductoResponse;
import cl.oursour.ms_catalogo.security.Autorizacion;
import cl.oursour.ms_catalogo.service.ProductoService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/productos")
public class ProductoController {

    private final ProductoService productoService;

    public ProductoController(ProductoService productoService) {
        this.productoService = productoService;
    }

    @GetMapping
    public List<ProductoResponse> listar() {
        return productoService.listar();
    }

    @GetMapping("/admin")
    public List<ProductoResponse> listarTodos(@RequestHeader(Autorizacion.HEADER_ROL) String rol) {
        Autorizacion.exigirAdmin(rol);
        return productoService.listarTodos();
    }

    @PatchMapping("/{idProducto}/activar")
    public ProductoResponse activar(@RequestHeader(Autorizacion.HEADER_ROL) String rol,
                                    @PathVariable Long idProducto) {
        Autorizacion.exigirAdmin(rol);
        return productoService.activar(idProducto);
    }

    @GetMapping("/{idProducto}")
    public ProductoResponse obtener(@PathVariable Long idProducto) {
        return productoService.obtener(idProducto);
    }

    @PostMapping
    public ResponseEntity<ProductoResponse> crear(@RequestHeader(Autorizacion.HEADER_ROL) String rol,
                                                  @Valid @RequestBody ProductoRequest req) {
        Autorizacion.exigirAdmin(rol);
        return ResponseEntity.status(HttpStatus.CREATED).body(productoService.crear(req));
    }

    @PutMapping("/{idProducto}")
    public ProductoResponse actualizar(@RequestHeader(Autorizacion.HEADER_ROL) String rol,
                                       @PathVariable Long idProducto,
                                       @Valid @RequestBody ProductoRequest req) {
        Autorizacion.exigirAdmin(rol);
        return productoService.actualizar(idProducto, req);
    }

    @DeleteMapping("/{idProducto}")
    public ResponseEntity<Void> eliminar(@RequestHeader(Autorizacion.HEADER_ROL) String rol,
                                         @PathVariable Long idProducto) {
        Autorizacion.exigirAdmin(rol);
        productoService.eliminar(idProducto);
        return ResponseEntity.noContent().build();
    }
}
