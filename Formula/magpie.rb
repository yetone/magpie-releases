class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5747/magpie-cli-darwin-arm64"
      sha256 "80fa0189366dfa5a27980e4c7a79d4e5289cb57692ece19692b9bd141c399653"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5747/magpie-cli-darwin-amd64"
      sha256 "085d397d3ef34eab499a19ec9039a463c7154c3cd5c7419f2bb1aa037cd05014"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5747/magpie-cli-linux-arm64"
      sha256 "4c2abf5cd10e4cfdef8f74400d3de505ac2aa7fbd446d013fbfd0b8b423da085"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5747/magpie-cli-linux-amd64"
      sha256 "0cbe776062ae2d5f549aa5206ecae267e70d01da63112ee9178079789b25717d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
