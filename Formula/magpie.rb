class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6237/magpie-cli-darwin-arm64"
      sha256 "ab879ae7077b083e50c44920c0b59fc0bc5662373bcf0434ef051c097d044f83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6237/magpie-cli-darwin-amd64"
      sha256 "25d815ac709584e000d91b968e4afb687a38620e07244b1ac4297fe2ff81bf36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6237/magpie-cli-linux-arm64"
      sha256 "9b5374ccf129558afd36aadc3405f901c23750055e42db75318987112597e711"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6237/magpie-cli-linux-amd64"
      sha256 "92e6eb9223505901ab41eb1b20ec790efddb96dd85bb0472f0bab51ddd125b56"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
