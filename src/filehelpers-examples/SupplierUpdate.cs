using FileHelpers;

namespace filehelpers_examples
{
    // mapping class generated based on supplier_update.csv
    // follows FileHelpers quick start conventions
    [DelimitedRecord(",")]
    [IgnoreFirst] // csv file contains a header row
    public class SupplierUpdate
    {
        // note: field names match header columns exactly (case-sensitive mapping not required)
        public int partId;
        public string? vendorName;
        public string? partName;
        public decimal supplierPrice;
        public int availableQty;
    }
}
