class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5643/magpie-cli-darwin-arm64"
      sha256 "8ce3fe6bb1ac6eb11db1731d65e055548d2e71ff17da45d9bd42a227fd2b9a7b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5643/magpie-cli-darwin-amd64"
      sha256 "706a3a8676af8f9407f128aee57fd44da1f64c135db00913bdd1881169d4274e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5643/magpie-cli-linux-arm64"
      sha256 "052dd60aea1017a0b2e148a14524fc23a36977570105868ba7aee4fb23a622d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5643/magpie-cli-linux-amd64"
      sha256 "21dc86f520bb4f1c2ed5ff86b6d6a933f7fea1def8b04209e131ee22aeda1ef2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
