using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace TarifaReserva.Models;

public class ReservationRequest
{
    public decimal BaseFarePerAdult { get; set; }
    public SeasonType Season { get; set; }
    public CurrencyType Currency { get; set; }
    public List<PersonType> Passengers { get; set; } = new();
}
                                                                                    