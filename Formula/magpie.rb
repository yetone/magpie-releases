class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6238/magpie-cli-darwin-arm64"
      sha256 "24575d098278da48cd609adda29476db3a2288bbddb03b7cff49e98e72873cbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6238/magpie-cli-darwin-amd64"
      sha256 "a7474bc121a1796a985342169c0c6218d39062fc33824a5a653eb7078fd57597"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6238/magpie-cli-linux-arm64"
      sha256 "9ad5118bed5eee7c177b2ed15e5c31e76b49835c60ef85fa59e9b09e6e353b44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6238/magpie-cli-linux-amd64"
      sha256 "ada7f4da5e0aca0b2ac0574a5b62fae32a3984664b4f1937f4fb2dbec35a258d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
