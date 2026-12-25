class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7616/magpie-cli-darwin-arm64"
      sha256 "73453a4413d05a5818bc5c503db38ac370034a13cca69dc3702aa5a5be7c44d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7616/magpie-cli-darwin-amd64"
      sha256 "84ad81609f047e69515f2e7a4f84ebae199b2fe1be7b2506fec37ac2a8258418"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7616/magpie-cli-linux-arm64"
      sha256 "9dd67669f1ae706e2ec7b5d34e71a5aede8eba729fcac4cf5bc424727229a25f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7616/magpie-cli-linux-amd64"
      sha256 "63d5fb78a80514d6a466183d99196afe24ea5e2117d86c8e8db6e18042cd1016"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
