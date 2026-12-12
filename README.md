# Custom Enumerables

My own versions of Ruby's most used `Enumerable` methods, written for the
[Custom Enumerables project](https://www.theodinproject.com/lessons/ruby-custom-enumerables) in
The Odin Project's Ruby course.

| Mine | Built-in |
| --- | --- |
| `my_each` | `each` |
| `my_each_with_index` | `each_with_index` |
| `my_select` | `select` |
| `my_map` | `map` |
| `my_all?` | `all?` |
| `my_any?` | `any?` |
| `my_none?` | `none?` |
| `my_count` | `count` |
| `my_inject` | `inject` |

```ruby
require_relative 'lib/my_enumerables'

[1, 2, 3, 4].my_select(&:even?)        # => [2, 4]
[1, 2, 3, 4].my_inject(:+)              # => 10
%w[apple banana].my_map(&:upcase)       # => ["APPLE", "BANANA"]
[1, nil].my_all?                        # => false
%w[apple banana].my_any?(/nan/)         # => true
```

## How it works

`Array#my_each` is written with a plain `while` loop and `yield`. Everything else lives in the
`Enumerable` module and is built only on `my_each`, never on the built-in iterators. That means
any class that includes `Enumerable` and defines its own `my_each` gets all of these methods.

Like the originals:

- calling `my_each`, `my_each_with_index`, `my_select` or `my_map` without a block returns an
  enumerator;
- `my_all?`, `my_any?` and `my_none?` accept a block, a pattern (such as a class or a regular
  expression) or nothing at all;
- `my_inject` accepts a block, a starting value, a symbol, or a starting value and a symbol.

## Tests

The specs check each method against the built-in method it copies.

```bash
bundle install
bundle exec rspec
bundle exec rubocop
```

RSpec and RuboCop also run on GitHub Actions after every push.
