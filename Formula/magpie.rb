class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5862/magpie-cli-darwin-arm64"
      sha256 "fbb00aa57877b6e78638d1b692faa535ae52cb0b54766e4e8baf796e2970a4cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5862/magpie-cli-darwin-amd64"
      sha256 "58c2716c0589bfcfad8a07ab51a6fb96c905e5f9c383b4c04d7cae6db3a2a682"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5862/magpie-cli-linux-arm64"
      sha256 "95607eda28ffa757eb6af6f7ace10799048091f137da69fa65c29bc7e54e7625"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5862/magpie-cli-linux-amd64"
      sha256 "f1dddc867c94f3ea04ca07714aa48b87099eb1f6a17166a60406056b206c9f8b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
