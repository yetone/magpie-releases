class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5896/magpie-cli-darwin-arm64"
      sha256 "7eb99feea02edd323c39d12be9844b0b338f78e63e291ee20422eb9f7719c17b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5896/magpie-cli-darwin-amd64"
      sha256 "16d5a92fdf56ee2a9637f6fa83c94ff08ac1a343d5882d377083aff79007daed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5896/magpie-cli-linux-arm64"
      sha256 "5e9d56de203dc275a5f78369a075b061f40b9e701fee0085c1e054235d0b507d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5896/magpie-cli-linux-amd64"
      sha256 "183077175aa5ab554e71c13b7d66e1d9286180edda5b1a3c59411435e401bf6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
