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
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = $"Random Item {new Random().Next(1, 1000)}",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().Next(1, 1000),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var result = new { 
                Success = true, 
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow,
                Id = new Random().Next(1, 1000)
            };
            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Success = true, 
                Message = $"Data updated for ID {id}",
                UpdatedAt = DateTime.UtcNow,
                Id = id
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Success = true, 
                Message = $"Item with ID {id} has been deleted",
                DeletedAt = DateTime.UtcNow,
                Id = id
            };
            return Ok(result);
        }
    }
}