class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7691/magpie-cli-darwin-arm64"
      sha256 "d142ec83f6533cb4c5a17e83f73dc6db140216e484320efbf2ae1c240eadabd7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7691/magpie-cli-darwin-amd64"
      sha256 "4a06d2425506a07bd64060491bb681022d1ec20424e2bdc96a64bd8c4a317324"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7691/magpie-cli-linux-arm64"
      sha256 "5eb0b69a87d087a316d4c062315c039a0c2e738651c72f1657bf83a3d7d26ffa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7691/magpie-cli-linux-amd64"
      sha256 "207cc81fa73e9d1a0b6684c9a0b8d8aa4704326d180b51eb9fb7b168743d9ba8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
