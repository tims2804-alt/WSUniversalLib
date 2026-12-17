$ErrorActionPreference = 'Stop'
Add-Type -Path (Join-Path $PSScriptRoot 'bin\Release\WSUniversalLib.dll')
$calc = [WSUniversalLib.Calculation]::new()
$tests = @(
    @(3,1,15,200,10,5552),
    @(1,1,15,4990,3,83747),
    @(1,1,1,997,0,1150),
    @(1,2,1,9988,0,11500),
    @(2,1,1,997,0,1400),
    @(2,2,1,9988,0,14000),
    @(3,1,1,997,0,2050),
    @(3,2,1,9988,0,20500),
    @(1,2,1,0.01,0,1),
    @(2,2,5,45.50,100,0),
    @(0,1,1,1,0,-1),
    @(4,1,1,1,0,-1),
    @(1,0,1,1,0,-1),
    @(1,3,1,1,0,-1),
    @(1,1,0,1,0,-1),
    @(1,1,-1,1,0,-1),
    @(1,1,1,0,0,-1),
    @(1,1,1,-1,0,-1),
    @(1,1,1,1,-1,-1),
    @(1,1,1,1,101,-1),
    @(1,1,1,[float]::NaN,0,-1),
    @(1,1,1,1,[float]::NaN,-1),
    @(1,1,1,[float]::PositiveInfinity,0,-1),
    @(1,1,1,[float]::MaxValue,0,-1),
    @(1,1,[int]::MaxValue,10,0,-1)
)
foreach ($case in $tests) {
    $category, $supplier, $count, $price, $discount, $expected = $case
    $actual = $calc.GetQuantityForOrder($category, $supplier, $count, $price, $discount)
    if ($actual -ne $expected) { throw "Case $case returned $actual" }
    "OK  ($category, $supplier, $count, $price, $discount) => $actual"
}
"Passed $($tests.Count) tests"
