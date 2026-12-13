class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6405/magpie-cli-darwin-arm64"
      sha256 "3226dc888a9a3826750ef8d59ca45f74cb3fdc95f4775f652fda432c4a3c3dec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6405/magpie-cli-darwin-amd64"
      sha256 "029afb51ec974a87265342a4154aadca622caacbe61f364fef57494901c39821"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6405/magpie-cli-linux-arm64"
      sha256 "1e88eaef246033461ece281abf82144b53637d76b6cbf5656db23916fa8a5fc0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6405/magpie-cli-linux-amd64"
      sha256 "e02baf203a63f8c07b783ba6cd0c65ff9f9ae69a0dad4dd1a2afd6bb4eb4b831"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
