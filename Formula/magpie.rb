class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5527/magpie-cli-darwin-arm64"
      sha256 "acb9efe27b3075bab1a3b67c67be91667db192757dc22e600b127385479e48f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5527/magpie-cli-darwin-amd64"
      sha256 "a59ecee4b7fbfdea8526577db770c26959f0c1cc815727d6bca6837ca2d99407"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5527/magpie-cli-linux-arm64"
      sha256 "d9c266c3a2e6827af2f01d1419e6476331f6566c3d044bf2e1ec8e3a5f0a6fdd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5527/magpie-cli-linux-amd64"
      sha256 "afd5b1b9fb69747109f93d652534943107d615ce6fc2beb96c9973c3d3888a04"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
