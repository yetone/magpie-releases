class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5912/magpie-cli-darwin-arm64"
      sha256 "3547c5c8d947720a1fe9db3fc6e08c228b4c3d4064bcca8a1788284e97d3d0f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5912/magpie-cli-darwin-amd64"
      sha256 "03910bb51c07e5d6ac41692496b71188e435049fcdfc7a9795ff20ea74747efd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5912/magpie-cli-linux-arm64"
      sha256 "639e970c2740ee425846167ca57bb4386ea503402e6482f1a7f4d6a39784f9a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5912/magpie-cli-linux-amd64"
      sha256 "1000e57f6c9a62f10d3d70541cf4d41bdf44aea227baf14c80b20774c150a876"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
