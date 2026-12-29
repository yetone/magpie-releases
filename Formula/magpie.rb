class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7973/magpie-cli-darwin-arm64"
      sha256 "474a733a602834ebb7847baecb7767926519ae94628da65cb5cb1c24fd5122f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7973/magpie-cli-darwin-amd64"
      sha256 "031460758d3128b39588f22ecb70f0d9464b4012d959b06673d3bd41bba7a22e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7973/magpie-cli-linux-arm64"
      sha256 "77fb533e9a80251cba542185736b6a3f1258cc2addf784b7fe0d3470ef420dbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7973/magpie-cli-linux-amd64"
      sha256 "9d2bb8825663920c83bfe07e1e9c70a3f1edef2d64a9e91295da09aed127e28e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
