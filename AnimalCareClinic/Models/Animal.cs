using System;
using System.Collections.Generic;

namespace AnimalCareClinic.Models;

public partial class Animal
{
    public int AnimalId { get; set; }

    public string? Name { get; set; }

    public string? Species { get; set; }

    public int? Age { get; set; }

    public int? OwnerId { get; set; }

    public virtual ICollection<Appointment> Appointments { get; set; } = new List<Appointment>();

    public virtual Owner? Owner { get; set; }
}
