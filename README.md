# CustomsDutyCalc

> Ruby library for calculating CIF valuation, import duties, and VAT taxes with exact BigDecimal arithmetic.

![Static Badge](https://img.shields.io/badge/ruby-CC342D?style=for-the-badge&logo=ruby&logoColor=CC342D&logoSize=auto&labelColor=white) ![Static Badge](https://img.shields.io/badge/ruby%20gems-E9573F?style=for-the-badge&logo=rubygems&logoColor=E9573F&logoSize=auto&labelColor=white) ![Static Badge](https://img.shields.io/badge/rubo%20cop-000000?style=for-the-badge&logo=rubocop&logoColor=000000&logoSize=auto&labelColor=white) ![Static Badge](https://img.shields.io/badge/git-F05032?style=for-the-badge&logo=git&logoColor=F05032&logoSize=auto&labelColor=white) ![Static Badge](https://img.shields.io/badge/github-181717?style=for-the-badge&logo=github&logoColor=181717&logoSize=auto&labelColor=white) ![Static Badge](https://img.shields.io/badge/visual%20studio%20code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=007ACC&logoSize=auto&labelColor=white) ![Static Badge](https://img.shields.io/badge/linux-FCC624?style=for-the-badge&logo=linux&logoColor=FCC624&logoSize=auto&labelColor=black) ![Static Badge](https://img.shields.io/badge/ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=E95420&logoSize=auto&labelColor=white)

`CustomsDutyCalc` computes Customs Insurance and Freight (CIF) totals, ad-valorem tariff duties, and landed tax obligations deterministically without floating-point errors.

## Built With

- **Ruby** (`lib/customs_duty_calc.rb`)
- **BigDecimal** (`>= 4.1`) for exact decimal arithmetic
- **RSpec** (`>= 3.13`) for unit specifications
- **RuboCop** & **rubocop-rspec** for static code analysis and style enforcement

## Getting Started

Follow the steps below to run the library and test suite locally.

### Prerequisites

- Ruby installed (configured with `TargetRubyVersion: 4.0` in `.rubocop.yml`)
- Bundler installed

### Setup

Clone the repository and move into the project directory:

```bash
git clone https://github.com/aristides1000/customs_duty_calc.git
cd customs_duty_calc
```

### Install

Install dependencies with Bundler:

```bash
bundle install
```

### Usage

```ruby
require_relative 'lib/customs_duty_calc'

cif = CustomsDutyCalc.cif_value(fob: '1000.00', freight: '150.00', insurance: '50.00')
taxes = CustomsDutyCalc.landed_taxes(cif: cif, duty_rate: '0.10', vat_rate: '0.16')
```

### Run tests

Run RSpec and RuboCop:

```bash
bundle exec rspec
bundle exec rubocop
```

## Authors

👤 **Arístides José Molina Pérez**

- GitHub: [@aristides1000](https://github.com/aristides1000)
- Twitter: [@aristides_1000](https://twitter.com/aristides_1000)
- LinkedIn: [LinkedIn](https://www.linkedin.com/in/aristides-molina/)

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

Feel free to check the [issues page](../../issues/).

## Show your support

Give a ⭐️ if you like this project!

## 📝 License

This project is [CC0 1.0 Universal](LICENSE) licensed.
