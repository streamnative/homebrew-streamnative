# typed: false
# frozen_string_literal: true

# Rendered by streamnative/oss-release (SNIP-198) from templates/homebrew/pulsarctl.rb. Do not edit by hand.
class Pulsarctl < Formula
  desc "CLI for Apache Pulsar written in golang"
  homepage "https://streamnative.io/"
  version "5.0.0.4"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/streamnative/pulsarctl/releases/download/v5.0.0.4/pulsarctl-amd64-darwin.tar.gz"
      sha256 "5add53b3b810f6669add548acbaef3b378cd0d51ba581cf5699f6d5f5be1b40c"
    end
    on_arm do
      url "https://github.com/streamnative/pulsarctl/releases/download/v5.0.0.4/pulsarctl-arm64-darwin.tar.gz"
      sha256 "8bae3aa5e32de071de58f8ff9b47c3a0114c5b9ff866d04c7c7aab4df55be7bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/streamnative/pulsarctl/releases/download/v5.0.0.4/pulsarctl-amd64-linux.tar.gz"
      sha256 "b3897ae3c7694989d1b64e06cd04a35abc1735629c922dcd98f00796340c733f"
    end
    on_arm do
      url "https://github.com/streamnative/pulsarctl/releases/download/v5.0.0.4/pulsarctl-arm64-linux.tar.gz"
      sha256 "60563689c0eec0275f2dcf573ece3b8f358ea997598e5a498f707229e68fd688"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script Dir["#{libexec}/pulsarctl"]
    bin.write_exec_script Dir["#{libexec}/plugins/pulsarctl-security_tool"]

    # Install completions
    (prefix/"completions").mkdir

    system "#{libexec}/pulsarctl completion zsh > #{prefix}/completions/_pulsarctl"
    system "#{libexec}/pulsarctl completion bash > #{prefix}/completions/pulsarctl.bash"

    zsh_completion.install "#{prefix}/completions/_pulsarctl"
    bash_completion.install "#{prefix}/completions/pulsarctl.bash"

    rmdir prefix/"completions"
  end

  test do
    out = shell_output("#{bin}/pulsarctl 2>&1")
    assert_match "a CLI for Apache Pulsar", out
  end
end
