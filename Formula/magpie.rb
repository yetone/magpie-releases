class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5701/magpie-cli-darwin-arm64"
      sha256 "5e6f52fd3e5fc9e9afcc8bdf23e3ace9b2f94a0e098ff03e147abd801395b413"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5701/magpie-cli-darwin-amd64"
      sha256 "85e5da10599014073f3952f455cb8840952cae6c349ddb9ce841a8ea906bfb1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5701/magpie-cli-linux-arm64"
      sha256 "448b0d5dd7270821292417f75668a58db415b3c7a9abc73266fc6bbc2a8596e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5701/magpie-cli-linux-amd64"
      sha256 "0fbc6ed5d9f19eb5345cfb01f79a4ea69deeea1bdc0512e24d2ac280b511fbfb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
