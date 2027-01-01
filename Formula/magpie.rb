class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8193/magpie-cli-darwin-arm64"
      sha256 "5c83ac39d3aac54045ae6fadc5a3ff9a3197d26bb93c3306f1655012b3b888ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8193/magpie-cli-darwin-amd64"
      sha256 "0aecaa011531b3e840666e67054484ec5648bac62fffbdafa8ba4015dae32981"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8193/magpie-cli-linux-arm64"
      sha256 "5e84d704446d97dbab19613dfeb1f5cf6b9da54dfe35f51643b8cdba906ca134"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8193/magpie-cli-linux-amd64"
      sha256 "ee49b8d699b722ccb6353b59ec028ba98883904d2e565a4eea71e671ee6bf858"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
