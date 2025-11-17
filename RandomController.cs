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

        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new[]
            {
                new { Id = 1, Name = "Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Item 3", Value = new Random().Next(1, 100) }
            };
            
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var item = new { Id = id, Name = $"Item {id}", Value = new Random().Next(1, 100) };
            
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Create([FromBody] CreateRequest request)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var newItem = new
            {
                Id = new Random().Next(100, 1000),
                Name = request.Name,
                Value = request.Value
            };

            _logger.LogInformation($"Created new item with ID: {newItem.Id}");
            
            return CreatedAtAction(nameof(GetById), new { id = newItem.Id }, newItem);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] UpdateRequest request)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var updatedItem = new
            {
                Id = id,
                Name = request.Name,
                Value = request.Value
            };

            _logger.LogInformation($"Updated item with ID: {id}");
            
            return Ok(updatedItem);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation($"Deleted item with ID: {id}");
            
            return NoContent();
        }
    }

    public class CreateRequest
    {
        public string Name { get; set; }
        public int Value { get; set; }
    }

    public class UpdateRequest
    {
        public string Name { get; set; }
        public int Value { get; set; }
    }
}