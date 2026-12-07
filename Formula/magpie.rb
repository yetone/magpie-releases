class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5877/magpie-cli-darwin-arm64"
      sha256 "55cde68b6d17c35630165425b47461342e301fea8f0b8ef9a94de0d17a130410"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5877/magpie-cli-darwin-amd64"
      sha256 "3d11ede7239eac2b7ca741379b1873a1fd1e78d2dbdcb36c22c28c1a12c3f0e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5877/magpie-cli-linux-arm64"
      sha256 "8b5a7d9c7bbd5e0aa59bed9fb331fb58a7aad4c43b4814bfdca2060bee95772e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5877/magpie-cli-linux-amd64"
      sha256 "a59fb75b1a0ca7aec4a05570fdd38167f0bcfa7d52ed59b3988f276511a06bcc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
