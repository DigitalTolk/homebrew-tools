class ExRunner < Formula
  desc "Runs ex agents (Claude Code, Codex) on this computer"
  homepage "https://github.com/DigitalTolk/ex-runners"
  version "0.0.5"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DigitalTolk/ex-runners/releases/download/v#{version}/ex-runner-#{version}-darwin-arm64.tar.gz"
      sha256 "7757335944a0585036a733877fe9be0bb20e0c61f8b921def7ea1026257fff4e"
    else
      url "https://github.com/DigitalTolk/ex-runners/releases/download/v#{version}/ex-runner-#{version}-darwin-amd64.tar.gz"
      sha256 "8e514a4c24361c51ee2969f6ceb48b7e2abc0ff14440a221232f92a9bfd6e8ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DigitalTolk/ex-runners/releases/download/v#{version}/ex-runner-#{version}-linux-arm64.tar.gz"
      sha256 "6901744a7a674a2bc3ff89cdeb6379cb1c56629f2f14b20ffac4c9a2e0fa5b56"
    else
      url "https://github.com/DigitalTolk/ex-runners/releases/download/v#{version}/ex-runner-#{version}-linux-amd64.tar.gz"
      sha256 "dbe7b719a79f6c4b826a36092d49a42c389b4aff1e993b4b09e4e0796421c3a9"
    end
  end

  def install
    bin.install "ex-runner"
  end

  def caveats
    <<~EOS
      Connect this computer to your ex account first:
        ex-runner login https://<your ex server>
      Then keep it running in the background, started at login:
        brew services start ex-runner
    EOS
  end

  service do
    run [opt_bin/"ex-runner", "start"]
    # Restart only after a crash: a runner that was disconnected on purpose
    # (removed on the Runners page, logged out) exits and must stay stopped.
    keep_alive crashed: true
    log_path var/"log/ex-runner.log"
    error_log_path var/"log/ex-runner.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ex-runner --version")
  end
end
