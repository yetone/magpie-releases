class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7980/magpie-cli-darwin-arm64"
      sha256 "84b2bd09d268937b823285f2b2fbdba70cd6c14079367edf11997cf42070a4a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7980/magpie-cli-darwin-amd64"
      sha256 "8492dcaf347af9a5d0dab348e0078f6c927c7b94ca522a4b71566dbeaf2db305"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7980/magpie-cli-linux-arm64"
      sha256 "1af208b3979cd8d8e812fa943cb71efa42f660bb400da9f27a040fd00609844a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7980/magpie-cli-linux-amd64"
      sha256 "5238e06829a317a4c03fbb74693d377640a34e02f64b41294d5157795d633823"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
