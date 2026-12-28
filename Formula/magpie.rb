class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7894/magpie-cli-darwin-arm64"
      sha256 "f38f3c21e83fc578f34627414672a9ce2b166d201f00b738e4f6c1441cd51b7c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7894/magpie-cli-darwin-amd64"
      sha256 "4e1634db10176f90587e083ff8fec0e1a44945e583478bf90ef3f46c80a49cb7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7894/magpie-cli-linux-arm64"
      sha256 "ebfdc2e45b00ef063ba2eaecdac67cc37df2a9bf3ffdd212abd2d16d9c24a494"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7894/magpie-cli-linux-amd64"
      sha256 "2033637f41de91af6c3a403a818acec02826bb24f30f394000865ddc0d51f315"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
