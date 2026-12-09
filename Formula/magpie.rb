class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6035/magpie-cli-darwin-arm64"
      sha256 "71395f9b9e64b656e2e8cf61cf23b5e21257e1cd8783093cbb2039c7c9ea28bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6035/magpie-cli-darwin-amd64"
      sha256 "8abf910863b0ddaf42d137029c3e2fe5fe39f188c409e6d8bfbbe07331b3e56d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6035/magpie-cli-linux-arm64"
      sha256 "0cc78aed70965698c8043e191b58e92e11a8ef1ad88305ed67c7cb96df9b3c3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6035/magpie-cli-linux-amd64"
      sha256 "78de57b3bdd0a6e220371b4ee695aa3ad77a0896995b2c83545a8c2f0e193dbc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
