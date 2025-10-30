// Arquivo de definição de serviço Thrift
// thrift_service_example.thrift

namespace java com.example.thrift
namespace py thrift_service_example

// Definição de exceção
exception InvalidOperation {
  1: i32 error_code,
  2: string error_message
}

// Definição de estrutura
struct Data {
  1: i64 id,
  2: string name,
  3: bool active = true
}

// Definição de serviço
service CalculatorService {
  // Operações matemáticas básicas
  i32 add(1: i32 num1, 2: i32 num2),
  i32 subtract(1: i32 num1, 2: i32 num2),
  i32 multiply(1: i32 num1, 2: i32 num2),
  i32 divide(1: i32 num1, 2: i32 num2) throws (1: InvalidOperation ouch),
  
  // Operações com dados
  Data createData(1: i64 id, 2: string name),
  Data getData(1: i64 id) throws (1: InvalidOperation ouch),
  bool updateData(1: Data data),
  bool deleteData(1: i64 id),
  
  // Operação de lista
  list<Data> getAllData(),
  
  // Operação de ping para testar conexão
  string ping(),
}

// Outro serviço de exemplo
service UserService {
  string createUser(1: string username, 2: string email),
  string getUser(1: string userId) throws (1: InvalidOperation ouch),
  bool updateUser(1: string userId, 2: string username, 3: string email),
  bool deleteUser(1: string userId),
  list<string> getAllUsers(),
  bool authenticate(1: string username, 2: string password),
}