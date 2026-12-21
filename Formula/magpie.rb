class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7018/magpie-cli-darwin-arm64"
      sha256 "7bc6948508d6ec46161d068b96ae8712f30cc26e5210bba612d54ae2fbb78cf5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7018/magpie-cli-darwin-amd64"
      sha256 "6e1897afb61cf3bd6ac5be96f98348944c67cc43b26e9b689e278b60a03988a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7018/magpie-cli-linux-arm64"
      sha256 "dacdc82ad38b797600ec42b03b0f4650ec98dce89b8343b18ef30585cdfc1ff0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7018/magpie-cli-linux-amd64"
      sha256 "900ed66f5faf4a544f1e5f703b4b80f0f38ccbf8bd2bed4c5762f84e5c194413"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
