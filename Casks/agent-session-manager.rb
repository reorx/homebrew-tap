cask "agent-session-manager" do
  version "1.1.0"
  sha256 "a81ac0c05fe96bb2479d461a3b5981492f2d73a3f72add7b2d5141f3da63f5b9"

  url "https://github.com/reorx/agent-session-manager/releases/download/v#{version}/AgentSessionManager-#{version}.dmg"
  name "Agent Session Manager"
  desc "Browse, search and resume Claude Code, Codex and Antigravity CLI sessions"
  homepage "https://github.com/reorx/agent-session-manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Agent Session Manager.app"

  uninstall quit: "com.reorx.agent-session-manager"

  zap trash: [
    "~/Library/Application Support/dev.reorx.AgentSessionManager",
    "~/Library/Caches/com.reorx.agent-session-manager",
    "~/Library/HTTPStorages/com.reorx.agent-session-manager",
    "~/Library/Preferences/com.reorx.agent-session-manager.plist",
    "~/Library/Saved Application State/com.reorx.agent-session-manager.savedState",
  ]
end
