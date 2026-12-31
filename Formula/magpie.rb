class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8112/magpie-cli-darwin-arm64"
      sha256 "58518b15918f1ada8c3b13b51b17decef532d454496bac784dab78ffe166be1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8112/magpie-cli-darwin-amd64"
      sha256 "00e6cede670b3968e68a14f26856f7d964923be9b089c1ce7e76d08d3beda4ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8112/magpie-cli-linux-arm64"
      sha256 "436b1dca02717b37b44ea29584d85a8fc456f40cf06642ff79321c1b8606705f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8112/magpie-cli-linux-amd64"
      sha256 "a084413ce58844e96d720dce8ce4e9605d664dedc36cca3d37f65458aca2823f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
