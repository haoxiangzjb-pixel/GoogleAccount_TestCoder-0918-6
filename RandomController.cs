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
            var randomValues = new[]
            {
                new { Id = 1, Name = "Random Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Random Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Random Item 3", Value = new Random().Next(1, 100) }
            };
            
            return Ok(randomValues);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { Id = id, Name = $"Random Item {id}", Value = new Random().Next(1, 100) };
            
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("Post method called with value: {Value}", value);
            
            var response = new { Success = true, Message = "Value received successfully", ReceivedAt = DateTime.UtcNow };
            
            return Ok(response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation("Put method called for id: {Id} with value: {Value}", id, value);
            
            var response = new { Success = true, Message = $"Value updated for ID {id}", UpdatedAt = DateTime.UtcNow };
            
            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("Delete method called for id: {Id}", id);
            
            var response = new { Success = true, Message = $"Item with ID {id} has been deleted", DeletedAt = DateTime.UtcNow };
            
            return Ok(response);
        }
    }
}