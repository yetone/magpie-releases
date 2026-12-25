class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7609/magpie-cli-darwin-arm64"
      sha256 "374fd0825e295d7edc2630224b502580b3f66297e1c51d65d0c7612bc7eb7331"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7609/magpie-cli-darwin-amd64"
      sha256 "9856e5783b29ecb320a29d1f4840018ed49059408f596c82bfb76e356eb74f28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7609/magpie-cli-linux-arm64"
      sha256 "30615e8455c62694442976650f95b23e4224d87ea2e1a57caa0f9984424621e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7609/magpie-cli-linux-amd64"
      sha256 "768129a3135dcf7385a7de7dc4e0dfb5ca65e29305f33d259095a696f3050cde"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
