class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7139/magpie-cli-darwin-arm64"
      sha256 "ca667d4bdde30ab2f5a143795a0360844fe3cbbdbe3c59adbd8bff1c298e5269"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7139/magpie-cli-darwin-amd64"
      sha256 "7a46d101b40288d160053a8d845983467bea964a0feb15b33d85356e226d948f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7139/magpie-cli-linux-arm64"
      sha256 "37eafedad7cfa9aede2f927c0403f2f204014e0d06c5317dce3c35fb27e02ab0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7139/magpie-cli-linux-amd64"
      sha256 "19855215458e859363ba51af1c8360cf8dc21255cf934abcd885eee244941c1c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
