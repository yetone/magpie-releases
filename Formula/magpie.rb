class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7593/magpie-cli-darwin-arm64"
      sha256 "fff5790be9411c8a654068266725501da493c14123cf6844a845412437eaedbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7593/magpie-cli-darwin-amd64"
      sha256 "135d794481101f33ef32750e35e94ef7384faf29c112f9c181bdee20f29f3a4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7593/magpie-cli-linux-arm64"
      sha256 "c4977a2a2f2c3469e6b6b3e7f44c180e3c752362d1a2c0cf39af51c46137ed2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7593/magpie-cli-linux-amd64"
      sha256 "21e60b71d476f3efb4984f4331ca76376bbe6b8179fa7e6c1e7339af981d17ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
