# Kronako Site Reimagination PRD

## Overview

Reimagine the Kronako/Jacob Giberson artist portfolio as a modern, image-led Hugo site that feels like a focused digital gallery. The site should foreground artwork immediately, make browsing intuitive across paintings/photos/projects, and give each piece enough context to feel intentional without making the interface compete with the work.

## Goals

- Present artwork as the primary first-screen experience.
- Create a polished portfolio structure for paintings, photos, projects, about, and contact.
- Improve artwork discovery with curated homepage sections, filtering, and richer metadata.
- Modernize the visual system while preserving the existing content and Hugo workflow.
- Establish a clean source-to-published-site deployment path from `kronako` to `jakegibs617.github.io`.

## Non-Goals

- Do not migrate away from Hugo for this phase.
- Do not introduce a CMS until the content model and redesign are stable.
- Do not build ecommerce or checkout in the first release.
- Do not rewrite all artist copy before the visual/content structure is proven.

## Audience

- Gallery visitors and collectors evaluating the body of work.
- Friends, collaborators, and potential clients looking for a clear artist identity.
- The artist/site owner maintaining and publishing new work over time.

## Current State

The current Hugo source lives in `kronako` and publishes static output to `jakegibs617.github.io`. Existing sections include:

- `content/paintings`
- `content/photos`
- `content/projects`
- `content/blogs`
- `content/about.md`

The site uses older static CSS/JS, including Lightbox assets. Hugo builds successfully, but current Hugo reports warnings for deprecated config and raw HTML rendering in several photo pages.

## Product Direction

The new site should behave less like a generic personal website and more like a compact gallery archive:

- Artwork appears immediately on the homepage.
- Navigation is minimal and predictable.
- Each artwork page has a large viewing area plus concise details.
- Browsing supports both curated presentation and archive-style exploration.
- The design is restrained, typography-forward, and image-first.

## Feature Requirements

### Homepage

- Show a first-screen portfolio grid or editorial feature area with selected works.
- Support a curated `featured` or `selected` front matter flag.
- Include direct entry points to Paintings, Photos, Projects, and About.
- Avoid marketing-style hero copy that delays access to the work.

### Artwork Indexes

- Build polished listing pages for paintings and photos.
- Display artwork thumbnail, title, year, medium/category, and availability when present.
- Support responsive grids across desktop, tablet, and mobile.
- Add optional filters for:
  - medium
  - year
  - series
  - availability
  - tags

### Artwork Detail Pages

- Show the artwork image prominently.
- Include title, year, medium, dimensions, series, availability, and notes.
- Add previous/next navigation within the current section.
- Preserve or replace lightbox behavior with a cleaner full-view interaction.

### About

- Rework About into:
  - short artist statement
  - concise bio
  - optional exhibitions/CV block
  - contact/social links

### Contact

- Add a simple contact section or page with email and relevant social/profile links.
- Keep it static for the first release.

### Content Model

Standardize artwork front matter:

```toml
title = "Concrete Organism"
date = 2020-01-01
year = "2020"
medium = "Acrylic on canvas"
dimensions = "24 x 36 in"
series = "Example Series"
availability = "available"
featured = true
weight = 10
tags = ["painting", "portrait"]
image = "images/paintings/concrete-organism.jpg"
alt = "Abstract figurative painting with ..."
```

Fields should be optional where older content does not yet have complete metadata.

## Design Requirements

- Use artwork as the dominant color and visual interest.
- Prefer neutral backgrounds, strong spacing, and crisp typography.
- Keep UI controls restrained and practical.
- Make mobile browsing feel intentional, not like a squeezed desktop grid.
- Avoid decorative graphics that distract from the work.
- Use consistent spacing, typography scale, and image ratios across sections.

## Technical Requirements

- Keep Hugo as the static site generator.
- Update `config.toml` for current Hugo compatibility.
- Resolve raw HTML warnings by using safe markdown configuration or Hugo shortcodes.
- Remove committed `.DS_Store` files.
- Review whether Lightbox should be replaced, upgraded, or removed.
- Add build/deploy documentation for publishing into `jakegibs617.github.io`.
- Ensure the site builds with `hugo` without errors.

## Proposed Information Architecture

- `/` - curated portfolio home
- `/paintings/` - painting archive
- `/paintings/{slug}/` - painting detail
- `/photos/` - photography archive
- `/photos/{slug}/` - photo detail
- `/projects/` - selected projects
- `/about/` - artist statement and bio
- `/contact/` - contact details, or contact block inside About

## Phased Plan

### Phase 1: Foundation

- Clean Hugo config warnings.
- Remove `.DS_Store` files from source.
- Audit current content/images.
- Define standardized front matter.
- Add initial design tokens in CSS.

### Phase 2: Visual Redesign

- Rebuild base layout, header, footer, and navigation.
- Create new homepage layout.
- Create new list/card components for artwork indexes.
- Create new artwork detail template.

### Phase 3: Content Enrichment

- Add metadata to existing paintings and photos.
- Add featured/selected works.
- Improve alt text and artwork descriptions.
- Rewrite About into artist statement plus bio.

### Phase 4: Interaction And Polish

- Add filtering or lightweight archive controls.
- Add previous/next navigation.
- Improve image viewing/lightbox behavior.
- Test responsive layouts across mobile and desktop.

### Phase 5: Deploy Workflow

- Add documented build command.
- Build source into the GitHub Pages checkout.
- Review generated diff.
- Commit and push source and published output separately.

## Success Criteria

- The homepage immediately communicates that this is an artist portfolio.
- A visitor can browse paintings or photos within one click.
- Artwork pages feel complete even with concise metadata.
- Site builds cleanly with Hugo.
- The user can add a new artwork with a predictable front matter pattern.
- The published repo can be updated from the source repo with a documented process.

## Open Questions

- Should photography and paintings share one unified artwork archive, or stay separate?
- Should availability be public-facing now, or kept as private metadata for later?
- Is the site primarily for gallery/collector presentation, personal archive, or client services?
- Should the visual tone lean more stark gallery, warm studio, or experimental/editorial?
- Do we want to keep the `kronako` name visible, or present everything under Jacob Giberson?

