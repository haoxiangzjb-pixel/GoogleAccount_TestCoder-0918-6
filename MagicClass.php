<?php

class MagicClass {
    private $properties = [];

    public function __construct($initialProperties = []) {
        $this->properties = $initialProperties;
    }

    public function __get($name) {
        if (array_key_exists($name, $this->properties)) {
            return $this->properties[$name];
        }
        echo "Property '{$name}' does not exist.\n";
        return null;
    }

    public function __set($name, $value) {
        $this->properties[$name] = $value;
    }

    public function __isset($name) {
        return isset($this->properties[$name]);
    }

    public function __unset($name) {
        unset($this->properties[$name]);
    }

    public function __call($name, $arguments) {
        echo "Method '{$name}' called with arguments: " . implode(', ', $arguments) . "\n";
        return "Result from {$name}";
    }

    public static function __callStatic($name, $arguments) {
        echo "Static method '{$name}' called with arguments: " . implode(', ', $arguments) . "\n";
        return "Result from static {$name}";
    }

    public function __toString() {
        return "MagicClass instance with properties: " . json_encode($this->properties);
    }

    public function __invoke($param = null) {
        echo "Object invoked with parameter: {$param}\n";
        return "Invoked with {$param}";
    }
}