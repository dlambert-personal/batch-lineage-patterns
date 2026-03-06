using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace filehelpers_examples
{
    [Table("Parts")]
    public class Part
    {
        [Key]
        public int partId { get; set; }

        [Required]
        public string vendorName { get; set; } = null!;

        [Required]
        public string partName { get; set; } = null!;

        [Column(TypeName = "REAL")]
        public decimal cost { get; set; }

        public int availableQty { get; set; }

        [Column(TypeName = "REAL")]
        public decimal listPrice { get; set; }
    }
}