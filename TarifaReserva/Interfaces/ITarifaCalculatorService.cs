using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using TarifaReserva.Models;

namespace TarifaReserva.Interfaces;

public interface ITarifaCalculatorService
{
    decimal Calculate(ReservationRequest request);
}