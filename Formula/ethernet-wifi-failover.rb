class EthernetWifiFailover < Formula
  desc "Prefer Ethernet on macOS and fall back to Wi-Fi during internet outages"
  homepage "https://github.com/jmbenedetto/ethernet-wifi-failover"
  url "https://github.com/jmbenedetto/ethernet-wifi-failover.git",
      tag:      "v0.2.0",
      revision: "05c8a85c5e196f6e9b80928d23435e55ce089dfb"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "make", "test"
    bin.install "monitor" => "ethernet-wifi-failover"
    libexec.install "switch", "deploy"
    pkgshare.install "local.ethernet-wifi-failover.plist", "local.ethernet-wifi-failover.monitor.plist"
  end

  def caveats
    <<~EOS
      List network devices with: ethernet-wifi-failover --list
      Monitor commands are read-only. Homebrew never starts a privileged service.
      For an existing service: ethernet-wifi-failover deploy --check
      After one-time administrator setup, use: ethernet-wifi-failover deploy
      Read the README for independent checksum verification and rollback.
      Never run the switcher or updater directly from Homebrew as root.
    EOS
  end

  test do
    assert_match "Order  Device", shell_output("#{bin}/ethernet-wifi-failover --list")
    assert_match "Usage:", shell_output("#{bin}/ethernet-wifi-failover --active 2>&1", 64)
    assert_match "deploy [--check]", shell_output("#{bin}/ethernet-wifi-failover deploy --invalid 2>&1", 64)
    assert_equal "ready-v1", shell_output("#{libexec}/switch --deployment-protocol").strip
    assert_path_exists libexec/"deploy"
    assert_path_exists pkgshare/"local.ethernet-wifi-failover.plist"
  end
end
