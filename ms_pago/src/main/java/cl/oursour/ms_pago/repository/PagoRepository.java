package cl.oursour.ms_pago.repository;

import cl.oursour.ms_pago.model.Pago;
import cl.oursour.ms_pago.model.EstadoPago;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

public interface PagoRepository extends JpaRepository<Pago, Long> {

    List<Pago> findByIdPedidoIn(Collection<Long> idsPedido);

    boolean existsByIdPedidoAndEstado(Long idPedido, EstadoPago estado);

    // id_pedido es UNIQUE en el script: hay como máximo un pago por pedido
    Optional<Pago> findByIdPedido(Long idPedido);
}
