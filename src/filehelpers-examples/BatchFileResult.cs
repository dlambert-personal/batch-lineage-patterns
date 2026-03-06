namespace  filehelpers_examples
{
    class BatchFileResult
    {
        public string DataFilePath { get; set; }
        public string ErrorFilePath { get; set; }
        public int TotalRecords { get; set; }
        public int RecordReadSuccessCount { get; set; }
        public int RecordReadErrorCount { get; set; }
        public int RecordUpdateSuccessCount { get; set; }
        public int RecordUpdateFailureCount { get; set; }

        public string GetSankey()
        {
            return $@"---
config:
  sankey:
    showValues: true
---
sankey-beta

Read, Updated Success, {RecordReadSuccessCount}
Read, Updated Failure, {RecordReadErrorCount}

Parsed, Valid, {RecordUpdateSuccessCount}
Parsed, Invalid, {RecordUpdateFailureCount}";
        }
    }
}