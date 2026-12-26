cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7772"
  sha256 arm:   "c95b398b913f80308339b55422a1c400db8d3a4ea33637cc7d864e985ff64de7",
         intel: "1249e54f8722396266bd5c7c2dd749ee4385a4883529ea479af98f0fd087e82d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
