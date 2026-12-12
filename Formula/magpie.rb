class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6307/magpie-cli-darwin-arm64"
      sha256 "e5fcc7054c47bcdcdd4f28dff0073c0b61aea37ab5635b7171a5600994c7069d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6307/magpie-cli-darwin-amd64"
      sha256 "e79429555b813c2ac64043961769f61791086b430b8314b2df36c18603195744"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6307/magpie-cli-linux-arm64"
      sha256 "50189ef3fd697e37bd977c3fdc55b3a240ac0cd7ec08f0f3bdee85b15c4e0114"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6307/magpie-cli-linux-amd64"
      sha256 "dc3112dcddc522d61488bbeea527b9eef0293b7f4c8bb73793a9775746152386"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
