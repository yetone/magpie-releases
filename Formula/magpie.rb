class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7870/magpie-cli-darwin-arm64"
      sha256 "e91f3ae4f014941276886eb1934bda98c4cca0bfa7f39e75c7aa63898cfe0a9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7870/magpie-cli-darwin-amd64"
      sha256 "de2248c1dd5c2b649fd80f05b66bb3aee0fde51d367e95eba993c0e0dac467a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7870/magpie-cli-linux-arm64"
      sha256 "8b750734940d36366d42847a2a215121b7b4d9119b6fc566f71c3f30d88c1253"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7870/magpie-cli-linux-amd64"
      sha256 "e87bac7aa85ccacae3dc7c47a21de40d51db5c27d2f4d865b2591d7c991f69c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
