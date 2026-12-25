class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7573/magpie-cli-darwin-arm64"
      sha256 "bfff5d65958ac0af7be7ca7617b659e54c3d93ded0029a41fe3259857dafe086"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7573/magpie-cli-darwin-amd64"
      sha256 "e5d4e24035a9a87cff3b8a69c186242877c8af5c7d4f1c4c85fa01075fb43f7f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7573/magpie-cli-linux-arm64"
      sha256 "e250a90cd5a1e173c9a40553cb495f66a1480d15e72d68e3e7605b71f6fd0cfc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7573/magpie-cli-linux-amd64"
      sha256 "6007ff0c01b25b2ab9ec2a6fde976afe8f9455b9a1970a40bfad5b81fa3c0432"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
