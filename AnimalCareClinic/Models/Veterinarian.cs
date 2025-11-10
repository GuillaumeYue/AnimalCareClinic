using System;
using System.Collections.Generic;

namespace AnimalCareClinic.Models;

public partial class Veterinarian
{
    public int VetId { get; set; }

    public string? FullName { get; set; }

    public string? Specialty { get; set; }

    public string? Phone { get; set; }

    public string? Email { get; set; }

    public string? Availability { get; set; }

    public virtual ICollection<Appointment> Appointments { get; set; } = new List<Appointment>();
}
