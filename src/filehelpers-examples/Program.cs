
using filehelpers_examples;

IPartsContext dbContext = new PartsContext();

dbContext.Seed("master_data.sql");

IInventoryFileEngine engine = new InventoryFileEngine();
var inventoryUpdate = new InventoryUpdate(engine, dbContext);
var result = inventoryUpdate.ReadInventoryUpdateFile("supplier_update.csv");
result = inventoryUpdate.ApplyUpdates();
Console.WriteLine(result.GetSankey());

