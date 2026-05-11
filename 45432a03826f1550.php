<?php

class Car
{
    private $isRunning = false;

    public function start(): void
    {
        if ($this->isRunning) {
            echo "汽车已经在运行中。" . PHP_EOL;
            return;
        }
        $this->isRunning = true;
        echo "汽车已启动。" . PHP_EOL;
    }
}

