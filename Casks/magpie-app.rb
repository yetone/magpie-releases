cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6299"
  sha256 arm:   "06f445ae3d5954928bf80f8569334f321b15096766d4a51277b9112715130f4e",
         intel: "dceb23350c59d0afbb798e82874753b5f6cedfbf9899fd7ea45deda030a14792"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
