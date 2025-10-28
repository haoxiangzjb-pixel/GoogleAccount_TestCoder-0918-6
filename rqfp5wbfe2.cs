using UnityEngine;

public class MovementScript : MonoBehaviour
{
    public float speed = 5.0f; // Speed of movement
    public Vector3 direction = Vector3.forward; // Direction of movement (default forward)

    void Update()
    {
        // Move the object forward based on the specified direction and speed
        transform.Translate(direction * speed * Time.deltaTime);
    }
}