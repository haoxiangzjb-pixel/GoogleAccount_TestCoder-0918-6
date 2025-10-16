using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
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
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Value = $"Random Value {id}",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomInput input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new { 
                Id = new Random().Next(1, 100), 
                InputValue = input.Value,
                Processed = true,
                Timestamp = DateTime.UtcNow 
            };
            return Ok(result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInput input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new { 
                Id = id, 
                InputValue = input.Value,
                Updated = true,
                Timestamp = DateTime.UtcNow 
            };
            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var result = new { 
                Id = id, 
                Deleted = true,
                Timestamp = DateTime.UtcNow 
            };
            return Ok(result);
        }
    }

    public class RandomInput
    {
        public string? Value { get; set; }
    }
}