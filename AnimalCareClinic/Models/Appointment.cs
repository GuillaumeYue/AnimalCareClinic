using System;
using System.Collections.Generic;

namespace AnimalCareClinic.Models;

public partial class Appointment
{
    public int ApptId { get; set; }

    public int? AnimalId { get; set; }

    public int? OwnerId { get; set; }

    public int? VetId { get; set; }

    public DateTime? ApptDate { get; set; }

    public string? Status { get; set; }

    public string? Notes { get; set; }

    public virtual Animal? Animal { get; set; }

    public virtual Owner? Owner { get; set; }

    public virtual Veterinarian? Vet { get; set; }
}
