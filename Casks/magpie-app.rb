cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7368"
  sha256 arm:   "07cf501dd771855ba524021bfd10bb354f6a5053fc721aa486806a0fc247f662",
         intel: "6c1c42352188b707da21473fc4d1554cceb12e32747de719dbaa184e304b51ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
