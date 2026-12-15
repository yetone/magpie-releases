class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6565/magpie-cli-darwin-arm64"
      sha256 "95b95837f6a1fe27bbffbde89327abd655100914ad40ffad55dff72614a08432"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6565/magpie-cli-darwin-amd64"
      sha256 "b86ae8e4d77842a25c2420763be2393696a133b9a98a57e904534c0f3fe8ad73"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6565/magpie-cli-linux-arm64"
      sha256 "3faf99d0282d6ce36210c8b78637c20fbe964f1c3de70394844e3fb05cf0ce0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6565/magpie-cli-linux-amd64"
      sha256 "b7442c24241a849c62723dd1e3da20265a301fa584fb6943a99a3b9be27cd071"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
