/*********   -1- Add the following directives ****************/
/********************************************************************/
using Microsoft.EntityFrameworkCore;
using AnimalCareClinic.Models;

var builder = WebApplication.CreateBuilder(args);


/***  -2- get the connection string  **********/
/********************************************************************/
string? myConnection = builder.Configuration.GetConnectionString("MyConnectionString");


// Add services to the container.
builder.Services.AddControllersWithViews();


/************************************************************************/
/***   -3- Add the dbContext (ContactListWebCoreMvcDbFirstContext)   **********/
/************************************************************************/
builder.Services.AddDbContext<AnimalCareDbContext>(options => { options.UseSqlServer(myConnection); });

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseRouting();

app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
