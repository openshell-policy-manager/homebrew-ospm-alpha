cask "ospm" do
  version "0.1.1"
  sha256 :no_check

  if Hardware::CPU.arm?
    url "https://github.com/openshell-policy-manager/core/releases/download/v0.1.1/ospm_0.1.1_darwin_arm64.tar.gz"
  else
    url "https://github.com/openshell-policy-manager/core/releases/download/v0.1.1/ospm_0.1.1_darwin_amd64.tar.gz"
  end
  name "OpenShell Policy Manager"
  desc "A secure CLI tool for managing NVIDIA OpenShell sandbox policies (Alpha)"
  homepage "https://github.com/openshell-policy-manager/core"

  binary "ospm"

  caveats <<~EOS
    OpenShell Policy Manager (Alpha)

    If blocked by macOS security:
      xattr -cr /opt/homebrew/bin/ospm

    Or approve in System Settings → Privacy & Security → Allow Anyway

    Usage:
      ospm init
      ospm wizard
      ospm generate
  EOS
end