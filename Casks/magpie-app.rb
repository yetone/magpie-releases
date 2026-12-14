cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6477"
  sha256 arm:   "ff59be14ebf9fe814807bfc76d463e0b7071c9356c7faafbdf66d906b05ecaa8",
         intel: "d920eb50b71c4ef69cc24e02d479b6a70765779776021193adaf7dd1a8de3760"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
