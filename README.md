# String Calculator Kata

A Ruby on Rails implementation of the classic [String Calculator Kata](https://osherove.com/tdd-kata-1/), built TDD-style with RSpec.

The kata exposes a single class method, `StringCalculator.add`, that takes a string of numbers and returns their sum. Each spec adds one more rule until the calculator supports custom delimiters of any length and multiple custom delimiters.

## Requirements

- Ruby `3.2.0` (see `.ruby-version`)
- Bundler
- Rails 8 (bundled via `Gemfile`)

## Setup

```bash
bundle install
```

## Running the tests

```bash
bundle exec rspec
```

To run just the calculator spec:

```bash
bundle exec rspec spec/models/string_calculator_spec.rb
```

## Usage

```ruby
StringCalculator.add("")              # => 0
StringCalculator.add("1")             # => 1
StringCalculator.add("1,2")           # => 3
StringCalculator.add("1\n2,3")        # => 6
StringCalculator.add("//;\n1;2")      # => 3
StringCalculator.add("//[***]\n1***2***3")    # => 6
StringCalculator.add("//[*][%]\n1*2%3")       # => 6
StringCalculator.add("1,1001")        # => 1   (numbers > 1000 are ignored)
StringCalculator.add("1,-2")          # raises "Negatives not allowed: -2"
```

## Features

The `add` method supports the following rules, each driven by a spec in `spec/models/string_calculator_spec.rb`:

| # | Rule | Example |
|---|------|---------|
| 1 | Empty string returns `0` | `""` → `0` |
| 2 | A single number returns itself | `"1"` → `1` |
| 3 | Comma-separated numbers are summed | `"1,2,3"` → `6` |
| 4 | Newlines also work as delimiters | `"1\n2,3"` → `6` |
| 5 | A custom single-character delimiter can be declared on the first line with `//x\n` | `"//;\n1;2"` → `3` |
| 6 | Negative numbers raise an error listing every negative | `"1,-2,-3"` → `Negatives not allowed: -2,-3` |
| 7 | Numbers greater than `1000` are ignored | `"1,1001"` → `1` |
| 8 | A custom delimiter of any length can be declared with `//[delim]\n` | `"//[***]\n1***2***3"` → `6` |
| 9 | Multiple custom delimiters can be declared with `//[d1][d2]\n` | `"//[*][%]\n1*2%3"` → `6` |

### Invocation counter

The class also tracks how many times `add` has been invoked:

```ruby
StringCalculator.reset_add_invoked_count
StringCalculator.add("1,2")
StringCalculator.add("3,4")
StringCalculator.get_add_invoked_count   # => 2
```

## Project layout

```
app/models/string_calculator.rb        # implementation
spec/models/string_calculator_spec.rb  # specs (driving the design)
```

## How it works

1. If the input starts with `//`, the first line is treated as the delimiter header.
   - `//;\n...` → `";"`
   - `//[***]\n...` → `"***"` (brackets stripped)
   - `//[*][%]\n...` → `["*", "%"]` (split on `][`)
2. The default delimiters `,` and `\n` are combined with any custom delimiter(s).
3. `Regexp.union(delimiters)` builds a single pattern, and `String#split` tokenizes the body.
4. Tokens are converted to integers; negatives raise an error, and values `> 1000` are filtered out before summing.
