using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using TarifaReserva.Interfaces;
using TarifaReserva.Models;

namespace TarifaReserva.Services;

public class CurrencyConverterService : ICurrencyConverter
{
    public decimal ConvertFromBrl(decimal amountInBrl, CurrencyType targetCurrency)
    {
        return targetCurrency switch
        {
            CurrencyType.BRL => amountInBrl,
            CurrencyType.USD => amountInBrl / 5.00m,
            CurrencyType.EUR => amountInBrl / 5.50m,
            _ => throw new ArgumentOutOfRangeException(nameof(targetCurrency), "Moeda inválida.")
        };
    }
}
