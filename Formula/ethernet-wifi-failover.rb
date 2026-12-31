class EthernetWifiFailover < Formula
  desc "Prefer Ethernet on macOS and fall back to Wi-Fi during internet outages"
  homepage "https://github.com/jmbenedetto/ethernet-wifi-failover"
  url "https://github.com/jmbenedetto/ethernet-wifi-failover.git",
      tag:      "v0.1.0",
      revision: "3aafec626870a848d5a22558e3af966a522edc0c"
  license "MIT"

  depends_on macos: :ventura

  def install
    system "make", "test"
    bin.install "monitor" => "ethernet-wifi-failover"
    libexec.install "switch"
    pkgshare.install "local.ethernet-wifi-failover.plist", "local.ethernet-wifi-failover.monitor.plist"
  end

  def caveats
    <<~EOS
      List network devices with: ethernet-wifi-failover --list
      The command is a read-only monitor. The switcher is in #{opt_libexec}/switch.
      Homebrew never activates a privileged network service. For active mode,
      review the templates in #{opt_pkgshare} and the project's README.
      After an upgrade, deploy the verified switcher to its root-owned location.
      Do not run a root daemon directly from a user-writable Homebrew prefix.
    EOS
  end

  test do
    assert_match "Order  Device", shell_output("#{bin}/ethernet-wifi-failover --list")
    assert_match "Usage:", shell_output("#{bin}/ethernet-wifi-failover --active 2>&1", 64)
    assert_path_exists libexec/"switch"
    assert_path_exists pkgshare/"local.ethernet-wifi-failover.plist"
  end
end
