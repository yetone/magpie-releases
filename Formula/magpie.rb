class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5119/magpie-cli-darwin-arm64"
      sha256 "73f0f039f817a24fb164f94faa7f3e617081af6cfb1fb0fa289ad725d037e01f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5119/magpie-cli-darwin-amd64"
      sha256 "6ed84aeb6a82536bfc0af3d4c0bf4e1add604460bb6b2c803cc67b423e53b49d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5119/magpie-cli-linux-arm64"
      sha256 "7ddbed4956c83cfb6abc9f76abe89ef758003c67b772fddba828ec81e521309d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5119/magpie-cli-linux-amd64"
      sha256 "5ebd854675292eeb9cb72bd5d502785e56e9e181d0a6ee97ebf1a6f5e387783b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
