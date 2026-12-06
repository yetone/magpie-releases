class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5829/magpie-cli-darwin-arm64"
      sha256 "e7c1f03298fdbbcc99dd738c1e92cedd93f81dea8be500a9a5e958d243bd968f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5829/magpie-cli-darwin-amd64"
      sha256 "7d80e9df07642a09e8df78dc61749ada06c7a7e94164614fc1fe47a9bed9f0ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5829/magpie-cli-linux-arm64"
      sha256 "e14b691c1359c8949b34ba8bef036c6cc335091d8e9dc7dc2d87ff7ac15a1bbf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5829/magpie-cli-linux-amd64"
      sha256 "39d6aa31171ada0f8d0de315c29cf5b5b2b92b1840ba901f6431ea09e85d4471"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
