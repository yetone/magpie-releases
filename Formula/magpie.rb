class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7214/magpie-cli-darwin-arm64"
      sha256 "5aa12fe6c927e8f7353ef4bcfb16fb106b2d6949a475f6e76fd64d169c1c43ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7214/magpie-cli-darwin-amd64"
      sha256 "a88584ea9b6f8e15f1ceb6ec940571228bd2b6d5553cfb530384d9edabb723e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7214/magpie-cli-linux-arm64"
      sha256 "45cb3026cece275dbaa8c1c56a68ea195f52f92d1a2d1e71cb04905468e3feca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7214/magpie-cli-linux-amd64"
      sha256 "275c5f838dddcd92cd17849424e4b707e02b1e26f9063e7629fa67b531166c67"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
