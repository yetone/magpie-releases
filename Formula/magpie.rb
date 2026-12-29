class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8000/magpie-cli-darwin-arm64"
      sha256 "aabc04edc5c9ca3baf19195218ce3770753e024af5c6712c7202764720831782"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8000/magpie-cli-darwin-amd64"
      sha256 "a6f225f0198637508721a1ac4581ba6650efcf15b8e53a529b01a71a2b474f65"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8000/magpie-cli-linux-arm64"
      sha256 "d4e19b1794d0f246996fba60ae0692311225e2aeda8e9cb379c107d4ee261bd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8000/magpie-cli-linux-amd64"
      sha256 "f33677df1ac750c1dd33a09a41ac9b547e9aa0746f7288dcf9a9a47c4086e892"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
