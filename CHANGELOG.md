# Changelog

All notable changes to the Nebula skill will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2026-04-14

### Added
- Plugin marketplace structure (`.claude-plugin/marketplace.json`, `.claude-plugin/plugin.json`)
- Automated plugin registration in `install.sh`
- Immediate skill availability after installation (no Claude Code restart required)

### Changed
- `install.sh` now registers nebula as a Claude Code plugin in `~/.claude/settings.json`
- Updated README with automated installation instructions
- Added `jq` as a requirement for automated installation
- Enhanced documentation with both automated and manual installation paths

### Fixed
- Skill now loads immediately without requiring Claude Code restart

## [1.0.0] - 2026-04-14

### Added
- Initial release of Nebula skill
- Five-question reflection framework
- Automatic memory type detection (user, feedback, project, reference)
- Memory deduplication logic
- Date normalization (relative → absolute)
- Integration with Claude Code memory system
- Comprehensive documentation (README, EXAMPLES)
- Installation script
- MIT License

### Features
- ✅ Structured reflection after work completion
- ✅ Intelligent filtering (only saves actionable learnings)
- ✅ MEMORY.md index management
- ✅ Global scope (works across all projects)
- ✅ Hook integration support

### Documentation
- README.md with quick start guide
- EXAMPLES.md with 6 real-world scenarios
- skill.json manifest with metadata
- Installation script (install.sh)

## [Unreleased]

### Planned
- Auto-invocation mode (optional aggressive learning)
- Memory pruning recommendations (identify stale memories)
- Learning analytics (track memory growth over time)
- Export/import memory snapshots
- Integration with other Claude Code skills
- Template library for common memory patterns

---

[1.0.0]: https://github.com/theboringhumane/nebula-skill/releases/tag/v1.0.0
