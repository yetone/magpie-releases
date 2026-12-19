class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6804/magpie-cli-darwin-arm64"
      sha256 "fea2559733e21fe4a0a0598234a6212836a93828fa74c933101a8693cbc1cd9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6804/magpie-cli-darwin-amd64"
      sha256 "d18fbad74eff62dd2046db733944b84a67440ff08c4086045ebf0196f0e1bf8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6804/magpie-cli-linux-arm64"
      sha256 "4ba8b1b9e61c79747511e0b81f74904937902ad6c68ef78fd1d0adde47bafa84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6804/magpie-cli-linux-amd64"
      sha256 "ed927faa83eb3002131bb1bd98f55e617eef27fb63796af61e2042f325b84856"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
