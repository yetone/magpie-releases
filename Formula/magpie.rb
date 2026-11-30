class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5149/magpie-cli-darwin-arm64"
      sha256 "9ba2596aa08cd6ad5c8817762960bb5866e28db779124d59035223f033fdf53b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5149/magpie-cli-darwin-amd64"
      sha256 "dc1da4ad50337ef17d09b5b02f0baa2d01923b83cf8cd334bc21a92ee07b6d8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5149/magpie-cli-linux-arm64"
      sha256 "356b2e322a10052082fc87ac680bfc0dc18060ff266a9fa61207721eb05f12d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5149/magpie-cli-linux-amd64"
      sha256 "bea38b17a95075cbdfb45cdc02e3a17467324a587bc0072fe9f996e8fa9c7711"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
