class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7560/magpie-cli-darwin-arm64"
      sha256 "c90ce956228dc6d868ae2681a45a1ed68ffe9755718bf83840a6a5799a219c91"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7560/magpie-cli-darwin-amd64"
      sha256 "338cf400b51fdb679f17f7ff28000a344047ab7d879d147de814caf9fbac5dc9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7560/magpie-cli-linux-arm64"
      sha256 "096300f53737c1ee2ff0ec00ac69451b402b05dcc95f7d232a57bcf5e6a9c22e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7560/magpie-cli-linux-amd64"
      sha256 "953de5ec5a9fb1e91e2fa4b1336006f26f23d1c11ef6e180af5f2b4bbca3bdd8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
