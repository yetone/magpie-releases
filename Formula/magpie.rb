class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5058/magpie-cli-darwin-arm64"
      sha256 "7f82b1a6466208418091170007e675183692a4e7c252d59b3e096cb0fb4c7631"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5058/magpie-cli-darwin-amd64"
      sha256 "49f35992f32458c7fa108fdcf8f28d15b8d0df90516c50a3f7df03858a5f002b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5058/magpie-cli-linux-arm64"
      sha256 "a07eb11f6363f33424aa0157757a698c7c50c322a018d7abe9ed43ea485ba7b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5058/magpie-cli-linux-amd64"
      sha256 "5afc02443381fd7277ceb386c0eb8c1a17d99f13f4cf71f6f285effac4e538e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
