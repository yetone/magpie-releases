class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6403/magpie-cli-darwin-arm64"
      sha256 "65d85c5c53d8511db7d596ab920c4f80bdbe8c2d9afe4255e8e593bff1075ed7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6403/magpie-cli-darwin-amd64"
      sha256 "061d755f86d187fe11b53560f8de371e47b224e90e9d6ee2de837494e3545d14"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6403/magpie-cli-linux-arm64"
      sha256 "3a19174f098916930531b04582ab30a34a20b31aa81561702aea44c36180e1f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6403/magpie-cli-linux-amd64"
      sha256 "47d9de842c7e325736e28bc3bbe2dfbaec77affe75c7238f7ff2b22077f8065c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
