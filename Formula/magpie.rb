class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6353/magpie-cli-darwin-arm64"
      sha256 "d0d805da4fc3e23d38bab5a4b50252fdcb7a256c12ee2b7d60c2f328172c4ebd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6353/magpie-cli-darwin-amd64"
      sha256 "cbabf5ce6643c7810ec04d9b0456351f4742df13bf221a0ad363a5b9b9a3f4d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6353/magpie-cli-linux-arm64"
      sha256 "4885e6e881246cc6984e95108eaad3387584e850d2eace7301b5dcc9aa69e1cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6353/magpie-cli-linux-amd64"
      sha256 "c188e5710b7c8a2c6a9c2354920aa5b4f848fb47350442bc2f036ec8d281e530"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
