# Kronako Site Reimagination Implementation Checklist

## 1. Project Setup

- [x] Confirm branch is `reimagine-site`.
- [x] Confirm Hugo builds locally with `hugo`.
- [x] Document local dev command: `hugo server -D`.
- [x] Document production build command.
- [x] Decide whether to keep `jakegibs617.github.io` as the generated output repo.

Notes:

- `git status --short --branch` confirmed the source repo is on `reimagine-site`.
- `hugo` builds successfully with Hugo `v0.161.1+extended+withdeploy`.
- Build currently emits known cleanup warnings for deprecated `languageCode` and raw HTML in photo pages; those are tracked in Section 2.
- Local and production commands are documented in `README.md`.
- Keep the sibling `jakegibs617.github.io` repository as generated GitHub Pages output for this phase.

## 2. Technical Cleanup

- [x] Remove committed `.DS_Store` files.
- [x] Confirm `.gitignore` ignores `.DS_Store` at all levels.
- [x] Update Hugo config from deprecated `languageCode` to `locale`.
- [x] Resolve raw HTML warnings in photo content.
- [x] Review whether `themes/kronako` is still needed.
- [x] Review whether old Lightbox files should be kept, replaced, or removed.
- [x] Run a clean Hugo build after cleanup.

Notes:

- Removed tracked `.DS_Store` files from the source tree and old vendored Lightbox package output.
- `.gitignore` now uses `**/.DS_Store` so macOS metadata is ignored at every depth.
- `config.toml` now uses `locale = "en-US"` for current Hugo compatibility.
- Goldmark raw HTML rendering is enabled because the existing photo pages intentionally use inline HTML image grids. These pages can be converted to shortcodes or richer page templates during the visual redesign.
- `themes/kronako` only contains a placeholder `index.html` and is not referenced by `config.toml`; leave it for now and remove it when the new layout system lands.
- Keep the old Lightbox files for the current site because `layouts/partials/painting.html`, `layouts/partials/stylesheets.html`, and `layouts/partials/footer.html` still reference them. Replace with a cleaner full-view interaction in Section 10.
- A clean `hugo` build now completes without warnings or errors.

## 3. Content Audit

- [x] Inventory all painting pages.
- [x] Inventory all photo pages.
- [x] Inventory all project pages.
- [x] Identify missing images.
- [x] Identify inconsistent front matter.
- [x] Identify artwork pages that need descriptions.
- [x] Identify artwork pages that need better titles or slugs.
- [x] Decide whether blog content stays in the redesign.

Notes:

- Full audit lives in `docs/content-audit.md`.
- Inventory found 15 painting pages, 3 photo pages, 1 project page, 1 blog page, and 1 About page.
- All painting/photo `image` URLs returned HTTP 200 when checked with `curl -L`.
- Blog content should stay in the repo for now, but remain outside primary redesign navigation unless the content strategy changes.

## 4. Content Model

- [x] Define final front matter fields for artworks.
- [x] Update painting archetype.
- [x] Update photo archetype.
- [x] Add optional fields for year, medium, dimensions, series, availability, featured, image, and alt text.
- [x] Add `featured` or `selected` metadata to homepage works.
- [x] Add `weight` metadata for manual ordering.
- [x] Normalize tags across paintings/photos/projects.

Notes:

- Final artwork front matter is documented in `docs/content-model.md`.
- Painting and photo archetypes now include optional redesign metadata.
- Existing painting/photo pages now include `year`, `series`, `availability`, `featured`, `weight`, normalized `tags`, and `alt`.
- `dateCreated` remains on painting pages for compatibility with the current templates until detail templates migrate to `year`.
- Project taxonomy should be revisited when project cards are redesigned; the only current project has no image-driven archive metadata yet.

## 5. Information Architecture

- [x] Confirm top-level nav items.
- [x] Decide whether Contact is its own page or part of About.
- [x] Decide whether paintings/photos remain separate or become one unified work archive.
- [x] Decide whether projects should be prominent or secondary.
- [x] Confirm final URL structure.
- [x] Add redirects or aliases for any changed URLs.

Notes:

- IA decisions are documented in `docs/information-architecture.md`.
- Top-level nav is Home, Paintings, Photos, Projects, About.
- Contact will live in About for the first redesign pass.
- Paintings and photos remain separate archives.
- No URLs changed in this pass, so no aliases are currently required.

## 6. Design Foundation

- [x] Define typography system.
- [x] Define color palette.
- [x] Define spacing scale.
- [x] Define image ratios and grid behavior.
- [x] Create base page width and layout containers.
- [x] Create reusable button/link styles.
- [x] Create responsive breakpoints.
- [x] Test baseline design on mobile and desktop.

Notes:

- Design tokens and baseline CSS are implemented in `static/css/styles.css`.
- The design foundation is documented in `docs/design-foundation.md`.
- Baseline responsive behavior was checked locally on desktop and mobile widths after the CSS pass.

## 7. Layout Templates

- [x] Rebuild `layouts/_default/baseof.html`.
- [x] Rebuild site head partials.
- [x] Rebuild header/nav partial.
- [x] Rebuild footer partial.
- [x] Rebuild homepage template.
- [x] Rebuild section list template.
- [x] Rebuild single artwork template.
- [x] Add reusable artwork card partial.
- [x] Add reusable metadata partial.
- [x] Add previous/next navigation partial.

Notes:

- Replaced the legacy W3/lightbox page shell with semantic base, head, header/nav, and footer templates.
- Added reusable `artwork-card`, `metadata`, and `previous-next` partials for archive, homepage, and artwork detail templates.
- Rebuilt the homepage, section list, and single templates around the standardized artwork metadata.
- Removed W3CSS and Lightbox stylesheet/script loading from the active layout stack; old assets remain in the tree until the image workflow is revisited.
- A clean `hugo` build completes without warnings or errors after the template pass.

## 8. Homepage

- [x] Show selected works immediately.
- [x] Add curated homepage ordering.
- [x] Add entry links to Paintings, Photos, Projects, and About.
- [x] Include concise artist/site identity.
- [x] Avoid oversized intro copy that delays artwork.
- [x] Verify homepage has strong mobile composition.

Notes:

- Homepage uses `featured = true` works sorted by `weight`, so selected work appears in curated order.
- The first viewport now pairs concise site identity with the selected-work grid instead of a full-screen intro.
- Entry links point to Paintings, Photos, Projects, and About with short supporting labels.
- Mobile CSS collapses the homepage to a single-column flow, removes sticky intro behavior, and resets the featured-card span.
- A clean `hugo` build completes without warnings or errors after the homepage pass.

## 9. Artwork Index Pages

- [x] Build painting archive page.
- [x] Build photo archive page.
- [x] Display thumbnail, title, year, and medium/category.
- [x] Add empty-state handling if metadata is missing.
- [x] Add optional filters or archive controls.
- [x] Verify archive pages work without JavaScript.
- [x] Verify archive pages on mobile.

Notes:

- Painting and photo archives now render through the shared section list template and artwork cards.
- Cards display thumbnail, title, year, medium/category, dimensions or series when present, and gracefully omit missing fields.
- Added a no-JavaScript archive controls partial with year chips and tag links.
- Empty sections render a clear empty state, and pages with missing images use the card placeholder.
- Mobile archive behavior uses the existing responsive grid and collapses archive controls to one column.
- A clean `hugo` build completes without warnings or errors after the archive pass.

## 10. Artwork Detail Pages

- [x] Display main artwork image prominently.
- [x] Display title and metadata.
- [x] Display description/body content.
- [x] Add previous/next links.
- [x] Add back-to-section link.
- [x] Add improved full-image/lightbox behavior.
- [x] Verify pages with incomplete metadata still look good.

Notes:

- Artwork detail pages now use a large contained image area with the title and metadata in a side panel.
- Added a reusable `artwork-facts` partial for year, medium, dimensions, series, and public availability.
- Detail pages render body content when present and omit empty metadata fields cleanly.
- Added back-to-section links, previous/next navigation, and a visible `View full image` action that opens the source image directly.
- Detail pages without images fall back to a stable placeholder block.
- A clean `hugo` build completes without warnings or errors after the detail pass.

## 11. About And Contact

- [x] Draft updated artist statement.
- [x] Draft concise bio.
- [x] Add contact email/link.
- [x] Add social/profile links if desired.
- [x] Add optional CV/exhibitions block.
- [x] Style About page consistently with portfolio pages.

Notes:

- Replaced the legacy About partial rendering with editable Markdown content in `content/about.md`.
- Drafted a refreshed artist statement from the existing process copy, keeping the same ideas but tightening the language.
- Added a concise bio, email link, Instagram link, and a simple CV/exhibition availability note.
- About now uses the shared page template and prose styling for consistent spacing, headings, and links.
- A clean `hugo` build completes without warnings or errors after the About pass.

## 12. Images

- [x] Locate all source artwork images.
- [x] Standardize image paths.
- [x] Add alt text for each artwork image.
- [x] Optimize image sizes for web.
- [x] Add responsive image handling if feasible.
- [x] Confirm lightbox/full-view images load correctly.
- [x] Check for broken image links.

Notes:

- Primary painting and photo images are remote Cloudinary URLs; no local source artwork files are currently stored in the repo.
- Standardized primary artwork/photo front matter images to Cloudinary `f_auto,q_auto` transforms where applicable.
- Existing artwork/photo pages already include `alt` text for each primary image.
- Artwork cards now use `loading="lazy"` and `decoding="async"`; detail images use `decoding="async"` and `fetchpriority="high"`.
- Full-image actions use the same primary Cloudinary URLs and were confirmed in generated detail markup.
- Checked all primary painting/photo image URLs with `curl -L`; every URL returned HTTP 200.
- A clean `hugo --cleanDestinationDir --ignoreCache` build completes without warnings or errors after the image pass.

## 13. Accessibility

- [x] Ensure semantic heading order.
- [x] Add meaningful alt text.
- [x] Ensure keyboard navigation works.
- [x] Ensure visible focus states.
- [x] Check color contrast.
- [x] Avoid text overlapping images or controls.
- [x] Test with reduced viewport widths.

Notes:

- Generated pages use semantic `h1`/`h2` ordering across home, archive, detail, and About templates.
- Added missing `alt` text to older inline photo-story images in the photo page bodies.
- Navigation, archive controls, artwork cards, full-image links, and previous/next links are keyboard-accessible native elements.
- Focus states now cover links, buttons, and archive `summary` controls.
- Added reduced-motion CSS to disable smooth scrolling and transitions for users who request it.
- Palette contrast was reviewed against the design tokens; body text, links, controls, and focus outlines remain high-contrast on the neutral backgrounds.
- Local server checks returned HTTP 200 for homepage, paintings, About, and sample detail pages at `http://localhost:1414/`.
- A clean `hugo --cleanDestinationDir --ignoreCache` build completes without warnings or errors after the accessibility pass.

## 14. SEO And Sharing

- [x] Add per-page titles.
- [x] Add per-page descriptions.
- [x] Add Open Graph metadata.
- [x] Add social preview images where useful.
- [x] Confirm sitemap generation.
- [x] Confirm canonical URLs.
- [x] Confirm `CNAME` behavior in published repo.

Notes:

- Head metadata now generates per-page titles, page/archive/artwork descriptions, canonical links, Open Graph tags, and Twitter summary-card tags.
- Artwork descriptions are generated from title, year, and medium when an explicit description is not present.
- Social preview images use the page image when available and fall back to the selected homepage artwork image.
- Production SEO check built to `/tmp/kronako-seo-check` with `https://www.jacobgiberson.com/` and confirmed canonical and `og:url` output.
- Hugo generated `sitemap.xml` successfully during the production SEO check.
- The sibling published repo still contains `CNAME` with `jacobgiberson.com`.
- A clean production `hugo` build completes without warnings or errors after the SEO pass.

## 15. Build And Deploy Workflow

- [x] Decide generated output destination.
- [x] Add deploy instructions to README.
- [x] Add optional deploy script.
- [x] Build `kronako` into `jakegibs617.github.io`.
- [x] Review generated output diff.
- [x] Commit source changes in `kronako`.
- [x] Commit generated output in `jakegibs617.github.io`.
- [ ] Push both repositories.

Notes:

- Generated output destination remains the sibling `../jakegibs617.github.io` repository for this phase.
- Added README deploy instructions and npm aliases for production build and Pages output.
- Added `scripts/deploy-pages.sh`, which runs Hugo with `--cleanDestinationDir --ignoreCache` into the sibling Pages repository.
- Added `static/CNAME` so clean generated output preserves the custom domain file.
- Built the redesigned site into `jakegibs617.github.io`; reviewed the generated diff, including redesigned HTML/CSS, removed stale generated pagination/alias pages, removed tracked `.DS_Store` files, and new tag archive output.
- Push is intentionally left for after local review.

## 16. QA

- [x] Run `hugo`.
- [x] Run `hugo server -D` and inspect locally.
- [x] Check homepage.
- [x] Check paintings archive.
- [x] Check photos archive.
- [x] Check project pages.
- [x] Check about/contact.
- [x] Check at least three artwork detail pages.
- [x] Check desktop viewport.
- [x] Check tablet viewport.
- [x] Check mobile viewport.
- [x] Check browser console for errors.
- [x] Check for broken links.
- [x] Check generated published output.

Notes:

- `hugo --cleanDestinationDir --ignoreCache` completes without warnings or errors.
- Local server is running at `http://localhost:1415/` because port `1414` was already in use.
- HTTP smoke checks returned `200` for home, paintings, photos, projects, About, sitemap, one photo detail page, one project page, and three painting detail pages.
- Browser screenshots were reviewed at desktop, tablet, and mobile widths; Cloudinary artwork images load after allowing network images to settle.
- Browser QA across home, archives, About, project, and three detail pages found no console warnings/errors and no broken images on those pages.
- Local generated-output crawl checked 46 HTML files and found no missing local `href` or `src` targets.
- Removed the stale `static/layouts/shortcodes/lbimg.html` file so Hugo no longer publishes template-source HTML into the public site.
- Rebuilt `kronako/public` and regenerated the sibling `jakegibs617.github.io` output after the cleanup.

## 17. Launch Readiness

- [ ] Confirm final content selection.
- [ ] Confirm final artist name/site branding.
- [ ] Confirm no private or placeholder content is published.
- [ ] Confirm generated site has expected custom domain files.
- [ ] Confirm GitHub Pages repo is clean after build.
- [ ] Confirm live site updates after push.
