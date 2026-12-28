class Keel < Formula
  desc "First-step server bootstrap and ops tool"
  homepage "https://github.com/DigitalTolk/keel"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DigitalTolk/keel/releases/download/v#{version}/keel_Darwin_arm64.tar.gz"
      sha256 "a2adf758c4f275d0a321d424249f593755c414ad692d3f4f42733f19fc449342"
    else
      url "https://github.com/DigitalTolk/keel/releases/download/v#{version}/keel_Darwin_x86_64.tar.gz"
      sha256 "c8464aa8e457b47156d8c374da2e0473622f2d8739d8580e3424069881350b58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DigitalTolk/keel/releases/download/v#{version}/keel_Linux_arm64.tar.gz"
      sha256 "4bf78d6820a043e9cfac4516c8c54c2598cfa8996343f2a0766fed59e4a840b4"
    else
      url "https://github.com/DigitalTolk/keel/releases/download/v#{version}/keel_Linux_x86_64.tar.gz"
      sha256 "fedd12fcab2d235955614705f595c5182141cab69df5d1d0292519b9ed4f34d1"
    end
  end

  def install
    bin.install "keel"
  end

  test do
    assert_match "keel", shell_output("#{bin}/keel --version")
  end
end
