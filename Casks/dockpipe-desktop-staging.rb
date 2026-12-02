# Generated from a completed staging release; update through the sync workflow.
cask "dockpipe-desktop-staging" do
  version "0.6.42-staging.46821923182.1.321e2773e056"

  on_arm do
    url "https://packages.staging.dockpipe.com/packages/candidates/0.6.42-staging.46821923182.1.321e2773e056/dockpipe-desktop_0.6.42_darwin_arm64.zip"
    sha256 "950a417a92245fe9896b98cff57d16fc94d413f84ea5d6da048e1502ae856ffa"
  end

  on_intel do
    url "https://packages.staging.dockpipe.com/packages/candidates/0.6.42-staging.46821923182.1.321e2773e056/dockpipe-desktop_0.6.42_darwin_amd64.zip"
    sha256 "b3b46481ee1093324bf37f297709e1004026498dfd6d782d457a88c798ef6770"
  end

  name "Dockpipe Desktop (staging)"
  desc "Desktop launcher and command-line runtime for Dockpipe workflows"
  homepage "https://github.com/Dockpipe-Industries/dockpipe"

  depends_on macos: ">= :ventura"
  depends_on formula: "dockpipe-industries/dockpipe/dockpipe-staging"

  app "DockPipe.app"

  caveats <<~EOS
    This is a staging candidate. Open Dockpipe from Applications.
    The dockpipe command is provided by the dockpipe-staging formula.
    Use this cask or the direct DMG installer, not both.
    Unsigned staging builds have not passed Apple's notarization checks.
  EOS
end
