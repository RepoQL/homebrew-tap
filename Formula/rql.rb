# Rendered by RepoQL.Core's publish workflow (build/homebrew/render-formula.sh).
# Do not edit the rendered copy in the tap by hand — the next release overwrites it.
class Rql < Formula
  desc "Structural code index that gives coding agents extra senses"
  homepage "https://repoql.com"
  version "1.7.26"

  livecheck do
    # FormulaAudit/LivecheckUrlSymbol misfires here: it treats the first `url`
    # call in the body — this one — as the stable url and suggests `url :stable`
    # against itself. The real stable urls live in the on_* blocks below and are
    # versioned, so they cannot drive livecheck. Audit waives that one cop via
    # --except-cops (inline disables are rejected by `brew audit`).
    url "https://downloads.repoql.ai/latest/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://downloads.repoql.ai/1.7.26/osx-arm64/rql-1.7.26-osx-arm64.tar.gz"
      sha256 "570ce121b46b0919e7f5b747e08b307c3b3be2a3d86d0c3895e2555ec6abf336"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.26/osx-x64/rql-1.7.26-osx-x64.tar.gz"
      sha256 "fc5b68b2237869438c6e2b8b8e7fc5c497d82e08377a2b038bf61552a4eb22d5"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.repoql.ai/1.7.26/linux-arm64/rql-1.7.26-linux-arm64.tar.gz"
      sha256 "cd166817cc792d31ec80587db19c49b90a47a13536826c96fcdc5a9eb357fdc4"
    end
    on_intel do
      url "https://downloads.repoql.ai/1.7.26/linux-x64/rql-1.7.26-linux-x64.tar.gz"
      sha256 "ad5cb997f16817f8714c35d1409e3a31099f26ebfdc08bc7cf72f184956582dc"
    end
  end

  def install
    bin.install "rql"
  end

  def caveats
    <<~EOS
      Run `rql install` to set up agent integrations.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rql --version")
  end
end
