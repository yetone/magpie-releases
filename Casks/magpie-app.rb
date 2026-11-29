cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5071"
  sha256 arm:   "3b1098fa07b9e19f020e6faf27b1d21be6984c1bfaccc6fa6f6aabc2876732a6",
         intel: "babcef58738701cd914c48198d0f0c3866e28efd49b38a6a45a8c3ad8273dc7b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
