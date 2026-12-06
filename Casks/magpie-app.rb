cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5850"
  sha256 arm:   "f9e589be7244b10fad0f0a4f4c1b00fd6f3c68729ef764e32c181139688b7f06",
         intel: "e1e024fb3956ac6f46606dde41ad08312ab55358d2446df50e30b26fe13ec1ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
