using filehelpers_examples;
using Microsoft.VisualStudio.TextTemplating;

namespace filehelpers_examples
{
    class InventoryUpdate
    {
        IInventoryFileEngine _engine;
        IPartsContext _context;
        public BatchFileResult Result {get; private set;}
        public InventoryUpdate(IInventoryFileEngine engine, IPartsContext context)
        {
            _engine = engine;
            _context = context;
            this.Result = new BatchFileResult();
        }

        public BatchFileResult ReadInventoryUpdateFile(string filePath)
        {
            this.Result = _engine.ReadInventoryUpdateFile(filePath);
            return this.Result;
        }

        public BatchFileResult ApplyUpdates()
        {
            var result = _engine.Result;
            int successCount = 0;
            int updateFailureCount = 0;
            if (_engine.SupplierUpdateRecs != null)
            {
                foreach (var record in _engine.SupplierUpdateRecs)
                {
                    var partName = record.partName;
                    if (!string.IsNullOrEmpty(partName))
                    {
                        var foundPart = _context.FindPartByPartName(partName);
                        if (foundPart != null)
                        {
                            successCount++;
                        }
                        else
                        {
                            updateFailureCount++;
                        }
                    }
                }
                result.RecordUpdateSuccessCount = successCount;
                result.RecordUpdateFailureCount = updateFailureCount;
            }
            return result;
        }
    }
}