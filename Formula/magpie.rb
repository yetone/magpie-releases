class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6760/magpie-cli-darwin-arm64"
      sha256 "003db131bcd16a6c675d3bfe5f716eee4c4bd119cbf55e64589750406f2d89df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6760/magpie-cli-darwin-amd64"
      sha256 "fe21fbb2351d374201754b2f51b6834b5dfb87a78693780efea1131531f923b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6760/magpie-cli-linux-arm64"
      sha256 "079355e20c2267dbeeaa04f5b1d7882e13a2464791931376be33037af899ef38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6760/magpie-cli-linux-amd64"
      sha256 "f454b1252abe46f37295984de1a7146ededa1575ff05a0f052dc7d35db61d758"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
