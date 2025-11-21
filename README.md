# systemq

Crystal language lib that abstracts gathering system information on a host

## Installation

1. Add the dependency to your `shard.yml`:

   ```yaml
   dependencies:
     systemq:
       github: your-github-user/systemq
   ```

2. Run `shards install`

## Usage

```crystal
require "systemq"
```

- CPU
- Memory
- Host
- Network
- Disk
- Users and Groups
- Process

### CPU

    sq = Systemq.new("cpu")
    puts sq["cpu"]







## Development

TODO: Write development instructions here

## Contributing

1. Fork it (<https://github.com/your-github-user/systemq/fork>)
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request

## Contributors

- [perfecto25](https://github.com/your-github-user) - creator and maintainer
