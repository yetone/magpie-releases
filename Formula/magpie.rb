class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6134/magpie-cli-darwin-arm64"
      sha256 "86d9c11fc9ce285243bfeb41a9fae0024bf0e50b7591baeb596d2380758624de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6134/magpie-cli-darwin-amd64"
      sha256 "4478db05b7d6009650dc9f779ef6927ff9e9cbef5f078412860b4c421d8f9ca3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6134/magpie-cli-linux-arm64"
      sha256 "046c94bd61852619dddf1059b75253ce01bd2a4441d257d3ddcb0e12e7e94a53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6134/magpie-cli-linux-amd64"
      sha256 "8068c5543855810b64e29d1e550f4a67bf42f9c7840e88eed65b547b3c810b9c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
