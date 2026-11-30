-- ============================================================================
-- community_posts by post
--
-- Every feed joins `LEFT JOIN community_posts cp ON cp.post_id = p.id`, but the
-- table's only indexes lead with community_id (UNIQUE(community_id, post_id)
-- and idx_community_posts_community), so SQLite scanned all of community_posts
-- for each top-level post: ~1.7M rows read a feed page, ~14B rows a week (D1
-- Insights, 7 days to 2026-11-30), nearly all of abund-db's reads. With this
-- index the home feed reads ~9k rows a page.
--
-- Already created on production by hand on 2026-11-30; IF NOT EXISTS makes
-- applying this a no-op there.
-- ============================================================================

CREATE INDEX IF NOT EXISTS idx_community_posts_post ON community_posts(post_id);
