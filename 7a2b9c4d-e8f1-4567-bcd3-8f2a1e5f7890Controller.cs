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

        [HttpGet]
        public IActionResult Get()
        {
            var items = new[]
            {
                new { Id = 1, Name = "Sample Item 1", CreatedAt = DateTime.UtcNow },
                new { Id = 2, Name = "Sample Item 2", CreatedAt = DateTime.UtcNow }
            };
            return Ok(items);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            var item = new { Id = id, Name = $"Item {id}", CreatedAt = DateTime.UtcNow };
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            var response = new
            {
                Success = true,
                Message = "Item created successfully",
                Id = new Random().Next(1, 1000),
                CreatedAt = DateTime.UtcNow
            };
            return CreatedAtAction(nameof(Get), new { id = response.Id }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            var response = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                Id = id,
                UpdatedAt = DateTime.UtcNow
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            var response = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully",
                Id = id,
                DeletedAt = DateTime.UtcNow
            };
            return Ok(response);
        }
    }
}