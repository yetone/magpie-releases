class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8010/magpie-cli-darwin-arm64"
      sha256 "0d3d557ae95d03d1f9414c0e57313aca4f44fa0f7a73f1d5fcb4d15e0c2eba29"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8010/magpie-cli-darwin-amd64"
      sha256 "ae915d623a2b78186721a7a0ed04d22d436347f138cb78a99e25445c2d40aab4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8010/magpie-cli-linux-arm64"
      sha256 "64d047a93acf05828c73ac6e4436872e25c79a97e440c8d1ec03b3e0dc75808e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8010/magpie-cli-linux-amd64"
      sha256 "4365934a02720c5832c881ecb70ba62a95b104d997948a8aa83408cab2709fe5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
