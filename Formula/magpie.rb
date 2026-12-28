class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7930/magpie-cli-darwin-arm64"
      sha256 "a8bc3a84df02c489a93a9d150cf8bb993cc615037b8a0e85dae57146fec60cc3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7930/magpie-cli-darwin-amd64"
      sha256 "42bb39d5cefe79b58a05a1916e805aff9c17a1bfe7fdc04205eefd28a73df2ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7930/magpie-cli-linux-arm64"
      sha256 "0dfd04083c7b482728c3cdbc08f0128ca7fecfe2b930e809c9f1213c272d0b85"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7930/magpie-cli-linux-amd64"
      sha256 "026bb9b0bb694dc358f0de2ed5caa4c3f36b9ac89e7207238e405c341135c775"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
