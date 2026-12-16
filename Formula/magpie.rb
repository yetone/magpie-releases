class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6607/magpie-cli-darwin-arm64"
      sha256 "b7cba4a6716718f49efcffb1e9c31ce3785eba0c6d7748b7140e10cbd14159d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6607/magpie-cli-darwin-amd64"
      sha256 "c121b1d4ced2f46e14e631acbf67881a2a9fbd48f973050e763fea57e744b08c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6607/magpie-cli-linux-arm64"
      sha256 "9dedc9f248f7ef26ac9c25a833d87ecee92081a71f78d46040ad2d46599b31dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6607/magpie-cli-linux-amd64"
      sha256 "b40130a5573b35d8166c4c38d03c8860a8524fc68c5cbed915c0f2064acb2b20"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
