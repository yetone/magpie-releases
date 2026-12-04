cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5613"
  sha256 arm:   "ceea3dc18e60751afd37aa3c17500aebec591331480fadc05af4664504ce0796",
         intel: "8544e174aaf46752b83ce2072cca67b76000e0250284df589f60a475249d80f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
