cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5390"
  sha256 arm:   "1c8dddcaad7fc7eb575448f9876feaf6c273c0b697e7f72dfcb4c118de70e4ec",
         intel: "fbe8554e2692f74a348242d0d4c404f65eac3e03bdce97ca28ec361bbe3452f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
