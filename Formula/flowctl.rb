class Flowctl < Formula
  desc "Command line interface for Flow"
  homepage "https://github.com/estuary/flow"
  # When updating this formula to a new version, you need to update this url as well as the "sha256" and "version" below!
  # For example: "shasum -a 256 v0.3.2.tar.gz"
  url "https://github.com/estuary/flow/archive/refs/tags/v0.6.17.tar.gz"
  sha256 "debf8d629f1ec77169708e6d0b67a8937a8277f3f255894aff40fed86df73f54"
  license "Business Source License 1.1"
  version "0.6.17"

  on_macos do
    resource "flowctl-binary" do
      url "https://github.com/estuary/flow/releases/download/v0.6.17/flowctl-multiarch-macos"
      sha256 "0cdd23ac687d380a415f90ff517d7fb3b43d8187d4415746c015571b5f7d1319"
    end
  end

  on_linux do
    on_arm do
      raise "flowctl can only be installed on x86_64 linux systems, please reach out to support@estuary.dev if you need flowctl on arm"
    end
    resource "flowctl-binary" do
      url "https://github.com/estuary/flow/releases/download/v0.6.17/flowctl-x86_64-linux"
      sha256 "2b3e6bd45a3404bfa982e761e22d95ae6f5fc9ae93456bcb118940a1b65da49a"
    end
  end

  def install
    binary_name = "flowctl-multiarch-macos"
    if OS.linux?
      binary_name = "flowctl-x86_64-linux"
    end

    resource("flowctl-binary").stage do
      bin.install binary_name => "flowctl"
    end

  end

  test do
    system "flowctl", "--version"
  end
end
