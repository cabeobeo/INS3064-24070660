<?php
// Exercise 3: Find Prime Numbers
function isPrime($n)
{
    if ($n < 2) {
        return false;
    }
    // Checking divisors up to the square root is enough
    for ($i = 2; $i * $i <= $n; $i++) {
        if ($n % $i == 0) {
            return false;
        }
    }
    return true;
}

$primes = [];
for ($n = 1; $n <= 100; $n++) {
    if (isPrime($n)) {
        $primes[] = $n;
    }
}

echo "<h2>Prime numbers from 1 to 100</h2>";
echo implode(", ", $primes);
echo "<br>Total: " . count($primes);
