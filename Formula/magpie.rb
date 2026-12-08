class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5938/magpie-cli-darwin-arm64"
      sha256 "19eb2c73fee6874dd860a59068891548ea1346798d6c0fdd563fe382d1ab280d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5938/magpie-cli-darwin-amd64"
      sha256 "bee05dd1cb0cc9ad7779e51ac3c2d93326d1f274b69f40f7f4ab0de241526c8b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5938/magpie-cli-linux-arm64"
      sha256 "31c96bef2777759addd0bd4f932c91a6805226cc4e477666872d3606310d2351"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5938/magpie-cli-linux-amd64"
      sha256 "e123d89138a806d28088e92dd8f0acd734b87e2355a7c96d31df3d8f7278e5c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
