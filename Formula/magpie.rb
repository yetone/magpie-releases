class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7080/magpie-cli-darwin-arm64"
      sha256 "8e66732af74541bbf0aab15d6003ae17fc063efa02596fe0587ee1852576c7c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7080/magpie-cli-darwin-amd64"
      sha256 "cb09509e0d6fd082bcab6f104fd3f5bfd79c349281cbfb1fa923993c15968582"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7080/magpie-cli-linux-arm64"
      sha256 "da1d7502c3e957fc59d1738f265f20cf4c3f00d7dcfd458bdafe21b4838cb1ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7080/magpie-cli-linux-amd64"
      sha256 "8b27bbd1a201eece6f7e88ac9a7187a71e01ca9faa3c99a66a17bac1e8be3920"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
