using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using TarifaReserva.Interfaces;
using TarifaReserva.Models;

namespace TarifaReserva.Services;

public class TarifaCalculatorService : ITarifaCalculatorService
{
    private readonly ICurrencyConverter _currencyConverter;

    public TarifaCalculatorService(ICurrencyConverter currencyConverter)
    {
        _currencyConverter = currencyConverter ?? throw new ArgumentNullException(nameof(currencyConverter));
    }

    public decimal Calculate(ReservationRequest request)
    {
        if (request == null)
            throw new ArgumentNullException(nameof(request));

        if (request.BaseFarePerAdult < 0)
            throw new ArgumentException("A tarifa base não pode ser negativa.");

        if (request.Passengers == null || request.Passengers.Count == 0)
            throw new ArgumentException("A reserva deve ter pelo menos um passageiro.");

        decimal subtotal = CalculatePassengerSubtotal(request.BaseFarePerAdult, request.Passengers);
        decimal withSeason = ApplySeason(subtotal, request.Season);
        decimal withDiscount = ApplyQuantityDiscount(withSeason, request.Passengers.Count);
        decimal finalValue = _currencyConverter.ConvertFromBrl(withDiscount, request.Currency);

        return decimal.Round(finalValue, 2, MidpointRounding.AwayFromZero);
    }

    private static decimal CalculatePassengerSubtotal(decimal baseFarePerAdult, List<PersonType> passengers)
    {
        decimal subtotal = 0m;

        foreach (var passenger in passengers)
        {
            subtotal += passenger switch
            {
                PersonType.ADT => baseFarePerAdult,
                PersonType.CHD => baseFarePerAdult * 0.5m,
                PersonType.INF => 0m,
                _ => throw new ArgumentOutOfRangeException(nameof(passengers), "Tipo de passageiro inválido.")
            };
        }

        return subtotal;
    }

    private static decimal ApplySeason(decimal amount, SeasonType season)
    {
        return season switch
        {
            SeasonType.Alta => amount * 1.30m,
            SeasonType.Baixa => amount,
            SeasonType.Fora => amount * 0.90m,
            _ => throw new ArgumentOutOfRangeException(nameof(season), "Temporada inválida.")
        };
    }

    private static decimal ApplyQuantityDiscount(decimal amount, int passengerCount)
    {
        decimal factor = passengerCount switch
        {
            <= 4 => 1.00m,
            >= 5 and <= 9 => 0.95m,
            _ => 0.90m
        };

        return amount * factor;
    }
}
