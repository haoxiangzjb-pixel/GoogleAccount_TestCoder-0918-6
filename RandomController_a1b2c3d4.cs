using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly List<string> SampleData = new List<string>
        {
            "Item 1",
            "Item 2", 
            "Item 3",
            "Item 4",
            "Item 5"
        };

        // GET: api/random
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(SampleData);
        }

        // GET: api/random/3
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }
            
            return Ok(SampleData[id]);
        }

        // POST: api/random
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }
            
            SampleData.Add(value);
            return CreatedAtAction(nameof(Get), new { id = SampleData.Count - 1 }, value);
        }

        // PUT: api/random/3
        [HttpPut("{id}")]
        public ActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }
            
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }
            
            SampleData[id] = value;
            return NoContent();
        }

        // DELETE: api/random/3
        [HttpDelete("{id}")]
        public ActionResult Delete(int id)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }
            
            SampleData.RemoveAt(id);
            return NoContent();
        }
    }
}