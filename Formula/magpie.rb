class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8126/magpie-cli-darwin-arm64"
      sha256 "2850dc65073514c5edfb055ee002be6bc4a48fe2d55719406bbcadde78e4d3e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8126/magpie-cli-darwin-amd64"
      sha256 "940094def1b27a83068d369b384ccd9238364ad6fb5c5f3b7094a4aaf1ab5910"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8126/magpie-cli-linux-arm64"
      sha256 "0d8ef5d1d3a75c6fa4b793469694e515a421bd1a1d977ea8b9dea77abb98b967"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8126/magpie-cli-linux-amd64"
      sha256 "b8f2b9f7c96d739733219f03757f3884b915cdc0e9294277523a9df952b53161"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
