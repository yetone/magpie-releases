class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5561/magpie-cli-darwin-arm64"
      sha256 "8ec073510127ca187194c105e2e54c0e8c7c7f95251572076ee5d828a72e29b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5561/magpie-cli-darwin-amd64"
      sha256 "40538f6a998f19f51bed2fceac24ae20c80a98e208053709eac2de3a309df469"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5561/magpie-cli-linux-arm64"
      sha256 "24ea28e114221388b70e1d84175e758b37051c1ba50313908b797e6f6920c799"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5561/magpie-cli-linux-amd64"
      sha256 "bd80542dd878b370a1e53c0cdf9c999f51a0b30e4da29dae77707703f3fe2de1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
