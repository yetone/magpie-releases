class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6581/magpie-cli-darwin-arm64"
      sha256 "40079714fecc8102c8a72cba48e80ea8b23a622167a2280323cbcd6120a08c4b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6581/magpie-cli-darwin-amd64"
      sha256 "d7580cf2709e0bd64f27937ccc4793814a347b9666b69f8e0a4ce2a0be1a1dd0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6581/magpie-cli-linux-arm64"
      sha256 "0c391f15565eb664290432b188c2057be1779b20d77fe5e6c1a86833aeea9a48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6581/magpie-cli-linux-amd64"
      sha256 "ab494962bcadfd353cd1c71eb9db997ee81e57530839c50fb8c2f8e6f72892ce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
