# frozen_string_literal: true

SimpleCov.formatter = if ENV.fetch("CI", false)
  SimpleCov::Formatter::JSONFormatter
else
  SimpleCov::Formatter::HTMLFormatter
end

SimpleCov.minimum_coverage(90)
SimpleCov.configure do
  enable_coverage :branch
  primary_coverage :branch

  skip "/test/"

  group "Calls", "lib/lunchmoney/calls"
  group "Objects", "lib/lunchmoney/objects"
  group "Core Files", [
    "lib/lunchmoney.rb",
    "lib/lunchmoney/api.rb",
    "lib/lunchmoney/configuration.rb",
    "lib/lunchmoney/deprecate.rb",
    "lib/lunchmoney/errors.rb",
    "lib/lunchmoney/exceptions.rb",
    "lib/lunchmoney/validators.rb",
    "lib/lunchmoney/version.rb",
  ]
end
