class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5875/magpie-cli-darwin-arm64"
      sha256 "64fc894b670d7e95f6c7f7dee8f009dc6f609b7b5aa87a70e5252e98f4eefbab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5875/magpie-cli-darwin-amd64"
      sha256 "b03e2ea4e19a6fd1f781e65c77f7f23afc556d1f782b31815d93dd0fa9eac222"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5875/magpie-cli-linux-arm64"
      sha256 "9f102669d2e7c858087faeefb0afc8a36fbae098f8c027c77eac28386a3bc054"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5875/magpie-cli-linux-amd64"
      sha256 "81a67ad25667c133f114c9c8aa9b49793a52f2e87c60455cc49e680deeb7e0e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
