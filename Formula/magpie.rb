class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5907/magpie-cli-darwin-arm64"
      sha256 "31d091fecf0cf5036ed0bc84332ddad2bd6b482530a537229dd85434474d52e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5907/magpie-cli-darwin-amd64"
      sha256 "606a57cf9adb6b0f0d6f88c2e6a7c7827fc165b9c5059fec7b214a70903f49ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5907/magpie-cli-linux-arm64"
      sha256 "a1ae027b4632c302a032d029b3a87457f53674ab35cae65369a41cd40e5005a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5907/magpie-cli-linux-amd64"
      sha256 "28e01b0976e3263f5dfdc4152b43de11f266ceff32120d55000d365d7b53a483"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
