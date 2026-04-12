cask "ospm" do
  version "0.1.1"
  sha256 :no_check

  url "https://github.com/openshell-policy-manager/core/releases/download/v0.1.1/ospm_0.1.1_darwin_amd64.tar.gz"
  name "OpenShell Policy Manager"
  desc "A secure CLI tool for managing NVIDIA OpenShell sandbox policies (Alpha)"
  homepage "https://github.com/openshell-policy-manager/core"

  license "MIT"

  binary "ospm"

  caveats <<~EOS
    OpenShell Policy Manager (Alpha)

    Usage:
      ospm init
      ospm wizard
      ospm generate
  EOS
end