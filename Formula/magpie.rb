class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5634/magpie-cli-darwin-arm64"
      sha256 "afc8234014670f8fe753d7915c98353d61550c4398c506b8fd21e9ebd967c3b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5634/magpie-cli-darwin-amd64"
      sha256 "d205a3e8291d0e5e30b5d137275492ef7eeaee62d92a63d8365fc7bbc3650e07"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5634/magpie-cli-linux-arm64"
      sha256 "e7a1149870d478e47eac07676cb2f280ebd65aefb46c7a1969aa07231efec745"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5634/magpie-cli-linux-amd64"
      sha256 "9f5bc9f971482e6e29d5f589073118e173563b62889dd4f6fcb76747625d0869"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
