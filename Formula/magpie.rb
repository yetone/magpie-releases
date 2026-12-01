class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5306/magpie-cli-darwin-arm64"
      sha256 "951ef84647a79b08d48de5db3b3dc18cccd67f80f57ff2b9b1771fb67abef6a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5306/magpie-cli-darwin-amd64"
      sha256 "bc955a728c7ce3919a539ccfef01aa5573c06d613b65b08297b35ca1c4f63671"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5306/magpie-cli-linux-arm64"
      sha256 "ddcab54b163a724a8b2a562bd2b21313309eb79182011833d4461dca5cc65090"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5306/magpie-cli-linux-amd64"
      sha256 "50b4823406a13e649b8c06f254fff5a246e3113feefa6d52c6c2ff8e4e2cd1c9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
