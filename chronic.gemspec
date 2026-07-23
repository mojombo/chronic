# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('lib', __dir__)
require 'chronic/version'

Gem::Specification.new do |s|
  s.name        = 'chronic'
  s.version     = Chronic::VERSION
  s.summary     = 'Natural language date/time parsing.'
  s.description = 'Chronic is a natural language date/time parser written in pure Ruby.'
  s.authors     = ['Tom Preston-Werner', 'Lee Jarvis']
  s.email       = ['tom@mojombo.com', 'ljjarvis@gmail.com']
  s.homepage    = 'https://github.com/mojombo/chronic'
  s.license     = 'MIT'

  s.required_ruby_version = '>= 3.0'

  s.rdoc_options        = ['--charset=UTF-8']
  s.extra_rdoc_files    = %w[README.md HISTORY.md LICENSE]
  s.files               = `git ls-files`.split("\n")
  s.require_paths       = ['lib']

  s.metadata = {
    'source_code_uri' => 'https://github.com/mojombo/chronic',
    'changelog_uri' => 'https://github.com/mojombo/chronic/blob/master/HISTORY.md',
    'bug_tracker_uri' => 'https://github.com/mojombo/chronic/issues',
    'rubygems_mfa_required' => 'true'
  }

  s.add_dependency 'numerizer', '~> 0.2'

  s.add_development_dependency 'activesupport', '>= 6.0'
  s.add_development_dependency 'minitest', '>= 5.19'
  s.add_development_dependency 'rake', '>= 13.0'
  s.add_development_dependency 'rubocop', '~> 1.79'
  s.add_development_dependency 'simplecov', '~> 0.22'
end
