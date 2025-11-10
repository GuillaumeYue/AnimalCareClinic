using System;
using System.Collections.Generic;

namespace AnimalCareClinic.Models;

public partial class Owner
{
    public int OwnerId { get; set; }

    public string? FullName { get; set; }

    public string? Phone { get; set; }

    public string? Email { get; set; }

    public string? Address { get; set; }

    public virtual ICollection<Animal> Animals { get; set; } = new List<Animal>();

    public virtual ICollection<Appointment> Appointments { get; set; } = new List<Appointment>();
}
