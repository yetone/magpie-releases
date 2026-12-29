class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7964/magpie-cli-darwin-arm64"
      sha256 "f12d5e5b5e6a88906bb6b5b007f7ed1cf0f09eb73f781ba5762f549da1edba66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7964/magpie-cli-darwin-amd64"
      sha256 "7cd3d601d8b620d0e2f4fd35809b0109470a00e6047e6fa4c75e1dd18f0cee2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7964/magpie-cli-linux-arm64"
      sha256 "10717ae8fd40f1035300d9ba2245b2404ecba3aa123a2c776cf3e52335cf8863"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7964/magpie-cli-linux-amd64"
      sha256 "db405750f50ea0b23ea1a8e7fdd669d4ad6b138d420c6942892374ef0eabbcbf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
