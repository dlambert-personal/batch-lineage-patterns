using System.Runtime.CompilerServices;
using Microsoft.EntityFrameworkCore;

namespace filehelpers_examples
{
    public interface IPartsContext
    {
        public void Seed(string filename);
        public Part? FindPartByPartName(string partName);
    }
   
    public class PartsContext : DbContext, IPartsContext
    {
        public DbSet<Part> Parts { get; set; }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseSqlite("Data Source=parts.db");
        }

        public void Seed(string filename)
        {
            this.Database.EnsureDeleted();
            this.Database.EnsureCreated();
            string sql = File.ReadAllText(filename);
            this.Database.ExecuteSqlRaw(sql);
        }

        public Part? FindPartByPartName(string partName) => Parts.FirstOrDefault(p => p.partName == partName);
    }
}