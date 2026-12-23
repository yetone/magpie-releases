class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7249/magpie-cli-darwin-arm64"
      sha256 "4cb64598010501cbd82f969a5f98386f23009452eabcceb8124c4507e3b13b35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7249/magpie-cli-darwin-amd64"
      sha256 "f1fdd9cfe86f614f501457fb1b0364156bbeb500b0edfde674f090d2fee4cbaf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7249/magpie-cli-linux-arm64"
      sha256 "c5124bc404d8106ffa4ded70da2277f655ca0a454c73a320e32ca02ff1b647c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7249/magpie-cli-linux-amd64"
      sha256 "2f0a37758bd9c5950e6ca1b37cf3a8479caa6959e8652c6e679916daadf72cd1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
