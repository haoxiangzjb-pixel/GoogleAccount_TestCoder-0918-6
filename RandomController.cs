using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var items = new[]
            {
                new { Id = 1, Name = "Item 1", Description = "First random item" },
                new { Id = 2, Name = "Item 2", Description = "Second random item" },
                new { Id = 3, Name = "Item 3", Description = "Third random item" }
            };

            return Ok(items);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Item {id}", Description = $"Random item {id}" };
            
            if (item == null)
            {
                return NotFound();
            }

            return Ok(item);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            _logger.LogInformation("Creating a new item");
            
            // In a real application, you would add the item to a database
            var newItem = new { Id = new Random().Next(100, 1000), Name = value?.name ?? "New Item", Description = value?.description ?? "New random item" };
            
            return CreatedAtAction(nameof(Get), new { id = newItem.Id }, newItem);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            _logger.LogInformation($"Updating item with ID {id}");
            
            // In a real application, you would update the item in a database
            var updatedItem = new { Id = id, Name = value?.name ?? "Updated Item", Description = value?.description ?? "Updated random item" };
            
            return Ok(updatedItem);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting item with ID {id}");
            
            // In a real application, you would remove the item from a database
            return NoContent();
        }
    }
}