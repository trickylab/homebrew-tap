class Heartbii < Formula
  desc "Keeps your Mac awake while AI coding agents work"
  homepage "https://github.com/trickylab/heartbii"
  version "0.1.1"
  license "MIT"

  bottle do
    root_url "https://github.com/trickylab/heartbii/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3efa0d7f4f656044a2e6bd3d8874f6353ecf05550d884a6efa4be1ae067b9ca0"
    sha256 cellar: :any_skip_relocation, big_sur:       "53cc7850c635470080027c7a088079d8205ecbac5107bff1fd421f15b9bf5aff"
  end

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/trickylab/heartbii/releases/download/v0.1.1/heartbii-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f88fc46d95f0c8f24e144988943e8bbb861ad83ea6bddac7f5ed49ec0186123e"
    end
    on_intel do
      url "https://github.com/trickylab/heartbii/releases/download/v0.1.1/heartbii-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "b2b7006872c9a9623c2b4c4f49b9c0d0759e099fd74f5fd3edd579e30e72f2b9"
    end
  end

  # A formula, not a cask: the app is not notarized, and macOS blocks such an app when a cask installs it.
  def install
    prefix.install "heartbii.app"
    # Through opt, so that the path stays the same after an upgrade.
    bin.write_exec_script opt_prefix/"heartbii.app/Contents/MacOS/heartbii"
  end

  service do
    run opt_prefix/"heartbii.app/Contents/MacOS/heartbii"
    process_type :interactive
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heartbii --version")
  end
end
