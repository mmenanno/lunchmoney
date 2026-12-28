# frozen_string_literal: true

expand :minitest, files: ["test/**/*_test.rb"], libs: ["test", "lib"]
expand :gem_build
expand :gem_build, name: "install", install_gem: true
expand :gem_build, name: "release", push_gem: true

tool :style, delegate_relative: :rubocop
tool :tapioca, delegate_relative: :rbi
tool :tc, delegate_relative: :typecheck
tool :cov, delegate_relative: :coverage
