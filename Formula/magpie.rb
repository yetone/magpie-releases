class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5189/magpie-cli-darwin-arm64"
      sha256 "1d6fa48b1c9d208fa4bd46e21012f33f5b5bb3dcd2253e97820eb5c0e45977f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5189/magpie-cli-darwin-amd64"
      sha256 "6dbd4d75f587949fe8f615f8e44b1c1ec6645260ddd5a4f4fdf8f8116b9511e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5189/magpie-cli-linux-arm64"
      sha256 "4961d32fbf49faadd91ebf29167f9c381bb6a9455dd8bffb4a8fee6b99b7e73d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5189/magpie-cli-linux-amd64"
      sha256 "c2d049d10c1f47fbf035d1e2f3831334ff7505594f78ca1024be10f19df2a7f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
