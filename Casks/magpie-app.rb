cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5858"
  sha256 arm:   "fdfac25a425a2347950fb0f64fc281cc8aa2762403f4a8df221066baaab52e87",
         intel: "12dea0ff3248af31f1306d8c4abf747bf0367ba3ee0e970baf3a799882e57cb7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
