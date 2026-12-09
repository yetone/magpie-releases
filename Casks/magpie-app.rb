cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6000"
  sha256 arm:   "9c2940553c8fb0962219bdc8184a2fbaf14cdd036f7e0afbe3dac3149b0b92a9",
         intel: "a6a87b506d903cac09d3951633e9f54721e2a31c8d6c15ceb77809f548a1a1a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
