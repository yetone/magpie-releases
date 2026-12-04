class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5566/magpie-cli-darwin-arm64"
      sha256 "c36b98a4cf2164a1f8921f7f033ec0358d1274223c35230ee5f40fb032a3bbca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5566/magpie-cli-darwin-amd64"
      sha256 "160be338717ce66e7fcff2f0ea13cfe85e9ea6b24380f1b27ad79518352c80c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5566/magpie-cli-linux-arm64"
      sha256 "e0d626223557b2ec61b4f70ff78290d993f59debc74201e6b12b4d6421468468"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5566/magpie-cli-linux-amd64"
      sha256 "a7371c3225ec8bcae11128fd6a54ef6384c321470670c65d5f5bd12acda99614"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
