class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5274/magpie-cli-darwin-arm64"
      sha256 "06ce93e6eb8826212d0977793862e0cf92b7666b79a959500db4e3df3d39acf7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5274/magpie-cli-darwin-amd64"
      sha256 "5fbbe49681bcfa4a2afa0f6b142512441c39a036fd6b2c69f411c41aa84edaff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5274/magpie-cli-linux-arm64"
      sha256 "438a0ffc56f82c36713b93c845e5fc4d7853a572b64a04befe60b5450fd2554e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5274/magpie-cli-linux-amd64"
      sha256 "ca659314c7b9ce33d399134aaa226bdd0df3b0a9657ba80fcef552a99cd201e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
