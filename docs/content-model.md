# Kronako Content Model

Artwork front matter should stay optional-first so older pages continue to render while the redesign gains richer archive and detail views.

## Artwork Fields

```yaml
---
title: "Concrete Organism"
date: 2013-05-19T06:51:58-04:00
draft: false
year: "2013"
medium: "Spray Paint and Concrete on Canvas"
dimensions: "19\" x 10\""
series: ""
availability: "unknown"
featured: true
weight: 40
tags:
  - painting
  - spray-paint
image: "https://res.cloudinary.com/..."
alt: "Concrete Organism, a 2013 spray paint and concrete work on canvas by Jacob Giberson."
---
```

## Field Notes

- `title`: Public artwork title.
- `date`: Hugo publish/sort date.
- `year`: Public-facing artwork year. Keep as a string so approximate or range values are possible later.
- `medium`: Public-facing medium or category.
- `dimensions`: Optional physical dimensions.
- `series`: Optional grouping for archive filters.
- `availability`: Optional public status; use `unknown` until availability is intentionally curated.
- `featured`: Marks selected homepage works.
- `weight`: Manual ordering. Lower numbers appear first when templates use weight sorting.
- `tags`: Normalized lowercase tags for filters and related work.
- `image`: Primary image URL.
- `alt`: Meaningful image alt text.
- `dateCreated`: Legacy painting field currently used by existing templates; keep until templates migrate to `year`.

## Taxonomy Seed

- Type tags: `painting`, `photo`, `project`.
- Painting medium tags: `acrylic`, `oil`, `spray-paint`, `ink`, `graphite`, `concrete`, `canvas`, `paper`, `panel`.
- Photo tags: `photography`, `interior`, `real-estate`, `documentation`.
- Project tags: `project`.
