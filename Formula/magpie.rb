class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5879/magpie-cli-darwin-arm64"
      sha256 "e11970c99b292ff82dd4039120af3467f18fe33f1b5cbbe88f422cda18b38f74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5879/magpie-cli-darwin-amd64"
      sha256 "aa3b0aacc18b20597625b45acb56cf8690e75e4bb779c7f2e5e0ee3c247b0934"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5879/magpie-cli-linux-arm64"
      sha256 "0074f5fecec7fb6a84003b4c9961ce2703da2ac468dc35d4fcb32e21b68334a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5879/magpie-cli-linux-amd64"
      sha256 "3ba11f1b5a2f6373d5dfe949d22b8f008b48a7ad326db84b6a14a019b6a385d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
