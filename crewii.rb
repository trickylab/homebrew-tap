class Crewii < Formula
  desc "Role-based engineering crew for OpenCode"
  homepage "https://github.com/trickylab/crewii"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trickylab/crewii/releases/download/v0.1.2/crewii-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "b5026ea8710719fb39c8105985598691f12450c9b70f02ff69c54a3baf139be8"
    end
    on_intel do
      url "https://github.com/trickylab/crewii/releases/download/v0.1.2/crewii-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "dd35f15ea2c217810853a2235e6afadacad11b19f048d56c305124d93f560124"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trickylab/crewii/releases/download/v0.1.2/crewii-v0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "33286b81e21b0e019e9b36ab4ba4ab8480624fbbc0951c4168631b21eff36538"
    end
    on_intel do
      url "https://github.com/trickylab/crewii/releases/download/v0.1.2/crewii-v0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c20345db3ce6968bb691d691c729cce1f873097f2b50a5a33d4d671d1f2f8c49"
    end
  end

  def install
    bin.install "crewii"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crewii --version")
  end
end
