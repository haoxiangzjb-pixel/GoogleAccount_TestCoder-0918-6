using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        // GET: api/randomlynamed
        [HttpGet]
        public IActionResult Get()
        {
            var items = new[]
            {
                new { Id = 1, Name = "Random Item 1", Description = "First randomly generated item" },
                new { Id = 2, Name = "Random Item 2", Description = "Second randomly generated item" },
                new { Id = 3, Name = "Random Item 3", Description = "Third randomly generated item" }
            };

            return Ok(items);
        }

        // GET: api/randomlynamed/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Random Item {id}", Description = $"Randomly generated item {id}" };
            
            if (item == null)
            {
                return NotFound();
            }

            return Ok(item);
        }

        // POST: api/randomlynamed
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            _logger.LogInformation("Creating a new randomly named item");
            
            // In a real application, you would add the item to a database
            var newItem = new { Id = new Random().Next(100, 1000), Name = value?.name ?? "New Random Item", Description = value?.description ?? "New randomly generated item" };
            
            return CreatedAtAction(nameof(Get), new { id = newItem.Id }, newItem);
        }

        // PUT: api/randomlynamed/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            _logger.LogInformation($"Updating randomly named item with ID {id}");
            
            // In a real application, you would update the item in a database
            var updatedItem = new { Id = id, Name = value?.name ?? "Updated Random Item", Description = value?.description ?? "Updated randomly generated item" };
            
            return Ok(updatedItem);
        }

        // DELETE: api/randomlynamed/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting randomly named item with ID {id}");
            
            // In a real application, you would remove the item from a database
            return NoContent();
        }
    }
}