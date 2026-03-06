using System.IO;
using System.Diagnostics;
using FileHelpers;

namespace  filehelpers_examples
{   
    interface IInventoryFileEngine
    {
        BatchFileResult Result {get;}
        BatchFileResult ReadInventoryUpdateFile(string filePath);
        public SupplierUpdate[]? SupplierUpdateRecs { get; }
    }
    class InventoryFileEngine:IInventoryFileEngine
    {
        BatchFileResult _result;
        public BatchFileResult Result => _result;
        public SupplierUpdate[]? SupplierUpdateRecs { get; private set; }

        public InventoryFileEngine()
        {
            _result = new BatchFileResult();
        }
        public BatchFileResult ReadInventoryUpdateFile(string filePath)
        {
            this._result.DataFilePath = filePath;
            var engine = new FileHelperEngine<SupplierUpdate>();
            // Switch error mode on
            engine.ErrorManager.ErrorMode = ErrorMode.SaveAndContinue;

            this.SupplierUpdateRecs = engine.ReadFile(this.Result.DataFilePath);
            if (engine.ErrorManager.HasErrors)
            {
                this._result.ErrorFilePath = Path.GetFileNameWithoutExtension(this.Result.DataFilePath) + ".errors.out";
                engine.ErrorManager.SaveErrors(this._result.ErrorFilePath);
            }
            this._result.TotalRecords = engine.TotalRecords;
            this._result.RecordReadSuccessCount = this.SupplierUpdateRecs.Length;
            this._result.RecordReadErrorCount = engine.ErrorManager.ErrorCount;
            return this._result;
        }
    }
}