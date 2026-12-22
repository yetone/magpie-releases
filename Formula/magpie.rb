class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7081/magpie-cli-darwin-arm64"
      sha256 "53fa15260caccd3b3f1bc47a96814547c3af6865509df7aaa27707077828bf79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7081/magpie-cli-darwin-amd64"
      sha256 "10348e85b5d1a4a9b5997484f1405172b0a8445f83f5dd23621c36cf71e98501"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7081/magpie-cli-linux-arm64"
      sha256 "bbea32fdcf2fdcb3c56b234ce01426d9fe2156f07b145a678da975eace900c26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7081/magpie-cli-linux-amd64"
      sha256 "5288e4d1833e14e1e4b1a37385de2dca14e5918d8e513095df4ef52599c6e7b4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
