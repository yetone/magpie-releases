cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7405"
  sha256 arm:   "1ab4b69d9ddd9c7a0093e5b7098647d37bdbba5be2da6c1be6d652b1dc9ccc91",
         intel: "96f011a06966471c8ea443e67cf22c8c7e28b79574316d40c74f026aa71ba82c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
