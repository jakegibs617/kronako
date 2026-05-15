# Kronako Content Audit

## Summary

- Paintings: 15 pages in `content/paintings`.
- Photos: 2 pages in `content/photos`.
- Projects: 1 page in `content/projects`.
- Blog: 1 page in `content/blogs`.
- About: 1 page at `content/about.md`.
- Referenced painting/photo image URLs were checked with `curl -L` and all returned HTTP 200.

## Paintings

| File | Title | Year | Medium | Image |
| --- | --- | --- | --- | --- |
| `content/paintings/Migraine-on-Paper.md` | Migraine on Paper | 2011 | Ink, Graphite, Acrylic on Paper | OK |
| `content/paintings/concrete-organism.md` | Concrete Organism | 2013 | Spray Paint and Concrete on Canvas | OK |
| `content/paintings/farm-house.md` | Farm House | 2015 | Spray Paint on Panel | OK |
| `content/paintings/hellboy.md` | Clash of Marvelinity | 2019 | Oil on Canvas | OK |
| `content/paintings/jerry.md` | Jerry | 2018 | Acrylic on Canvas | OK |
| `content/paintings/like-father-like-son.md` | Like Father Like Son | 2018 | Acrylic on Canvas | OK |
| `content/paintings/mask-on.md` | Watermelon | 2018 | Acrylic on Canvas | OK |
| `content/paintings/pondering-through-fog.md` | Pondering Through the Fog. | 2021 | Oil on Canvas | OK |
| `content/paintings/reach-out-and-touch-me.md` | Reach Out and Touch Me | 2013 | Oil on Canvas | OK |
| `content/paintings/scarred-perceptions-pt2.md` | Scarred Perceptions pt2 | 2015 | Spray Paint on Panel | OK |
| `content/paintings/scarred-perceptions.md` | Scarred Perceptions | 2013 | Oil on Canvas | OK |
| `content/paintings/street-worker-green.md` | Street Worker Green | 2013 | Spray Paint on Canvas | OK |
| `content/paintings/street-yellow.md` | Street Yellow | 2013 | Spray Paint on Concrete on Canvas | OK |
| `content/paintings/two-eight.md` | Two Eight | 2018 | Acrylic on Canvas | OK |
| `content/paintings/waiting-room.md` | Waiting Room | 2014 | Spray Paint on Panel | OK |

## Photos

| File | Title | Image |
| --- | --- | --- |
| `content/photos/interior-painting.md` | Interior Painting | OK |
| `content/photos/panorama.md` | Panorama | OK |

## Projects

| File | Title | Notes |
| --- | --- | --- |
| `content/projects/veracode.md` | Veracode | Has body content and no preview image metadata. |

## Blog

| File | Title | Recommendation |
| --- | --- | --- |
| `content/blogs/post1.md` | Post1 | Keep out of primary redesign navigation unless there is a clear content strategy for blog posts. |

## Front Matter Gaps

- Paintings use `dateCreated`; the redesign model should normalize this to `year`.
- Artwork pages do not yet include `alt`, `featured`, `weight`, `series`, `availability`, or normalized `tags`.
- `content/paintings/scarred-perceptions.md` includes an extra `titled` field that appears to be a typo.
- Photo pages only include `title`, `date`, `draft`, and `image`; they need category/medium, alt text, and optional archive ordering.
- Project pages need preview/thumbnail metadata if projects remain visible in homepage/archive cards.

## Description Gaps

- Painting pages currently have no body descriptions.
- Photo pages have body copy, but much of the visual structure is inline HTML that should eventually become template or shortcode-driven.
- About content should be rewritten during the About and Contact section.

## Retired Content

- `content/photos/realestate-newton.md` was removed from the launch path to retire the real estate photography portion of the site.

## Titles And Slugs To Review

- `content/paintings/Migraine-on-Paper.md` uses uppercase in the filename; prefer lowercase slugs.
- `content/paintings/hellboy.md` has title `Clash of Marvelinity`; decide whether the slug should match the public title.
- `content/paintings/mask-on.md` has title `Watermelon`; decide whether the slug should match the public title.
- `Pondering Through the Fog.` includes terminal punctuation; consider `Pondering Through the Fog`.
- `Scarred Perceptions pt2` should probably be normalized to `Scarred Perceptions, Part 2` or `Scarred Perceptions Pt. 2`.
- `Post1` is placeholder-like and should not be in the primary launch path.
