class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5329/magpie-cli-darwin-arm64"
      sha256 "99035695ef571843a8103b26f8be23cd970f083140c62eca53e316230cd79af3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5329/magpie-cli-darwin-amd64"
      sha256 "0990562e06c4f8be612c2fac6f80ee24195623d4d97005ff6b6b2bf2103af4e6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5329/magpie-cli-linux-arm64"
      sha256 "8dc7a86fd0be47726051696d19e46105b2ccabf1e73e8ad8e676cad0ff49cad1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5329/magpie-cli-linux-amd64"
      sha256 "b068eea3c9a90c30ba35d72e8911c91e4f30839e4369382ccbe5582d18b31fa7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
