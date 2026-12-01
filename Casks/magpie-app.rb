cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5288"
  sha256 arm:   "fd66bb2ee78a4fd1077f86b1016e1fca36787ff151ace90b152ebeaf2366fe3e",
         intel: "976a24bd1a1fc3391225aa698ca443719e9151375643c30907c243ba95297779"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
