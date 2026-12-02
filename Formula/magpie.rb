class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5431/magpie-cli-darwin-arm64"
      sha256 "8e438a598370acd7e5e30b576016014ab3e5edb8648a8fd0a65c4ad59134085c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5431/magpie-cli-darwin-amd64"
      sha256 "9f98170dc0ea86012d87b28117267eeeb58019d86a9bbca44eec08f903a77f2f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5431/magpie-cli-linux-arm64"
      sha256 "9bfeb82829c0d76532ef0509424af47f9c7ac7a35b93dcd6c16a59a04a56b254"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5431/magpie-cli-linux-amd64"
      sha256 "6589f360fb9673476c33048aee33a39f24968956d41a5c694c246d187b0e6ea7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
