# frozen_string_literal: true

$:.unshift File.expand_path('lib', __dir__)
require 'chronic/version'
require 'rake/testtask'

def version
  Chronic::VERSION
end

def open_command
  case RUBY_PLATFORM
  when /mswin|msys|mingw|cygwin|bccwin|wince|emc/
    'start'
  when /darwin|mac os/
    'open'
  else
    'xdg-open'
  end
end

Rake::TestTask.new(:test) do |t|
  t.libs << 'lib' << 'test'
  t.pattern = 'test/test_*.rb'
  t.warning = false
  t.verbose = false
end

desc 'Generate SimpleCov test coverage and open it in your browser'
task :coverage do
  ENV['COVERAGE'] = 'open'
  Rake::Task[:test].invoke
end

desc 'Open an irb session preloaded with this library'
task :console do
  sh 'irb -Ilib -rchronic'
end

desc "Release Chronic version #{version}"
task release: :build do
  unless `git branch` =~ /^\* master$/
    puts 'You must be on the master branch to release!'
    exit!
  end
  sh "git commit --allow-empty -a -m 'Release #{version}'"
  sh "git tag v#{version}"
  sh 'git push origin master'
  sh "git push origin v#{version}"
  sh "gem push pkg/chronic-#{version}.gem"
end

desc 'Build a gem from the gemspec'
task :build do
  FileUtils.mkdir_p 'pkg'
  sh 'gem build chronic.gemspec'
  sh "mv chronic-#{version}.gem pkg"
end

task default: :test
