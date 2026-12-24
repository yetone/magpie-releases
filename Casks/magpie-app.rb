cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7319"
  sha256 arm:   "9b410a2765c5662ab7888ce73371002a502e8aca088208395a8de9402056b0b4",
         intel: "662e4bd56681808094934bf2c6d8924e47c14a04ed59f810c6d13ca71e4c7bfc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
