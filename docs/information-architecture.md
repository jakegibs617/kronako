# Kronako Information Architecture

## Top-Level Navigation

- Home: `/`
- Paintings: `/paintings/`
- Photos: `/photos/`
- Projects: `/projects/`
- About: `/about/`

Contact should live inside About for the first redesign pass. A separate `/contact/` page can be added later if the contact content grows beyond a concise email/profile block.

## Archive Strategy

Paintings and photos should remain separate top-level archives for now. They have different browsing contexts and metadata needs, and the current content volume is small enough that separate archives will keep the navigation clear.

Projects should remain top-level but secondary in presentation. They belong in navigation and homepage entry links, but artwork should remain the dominant first-screen experience.

## URL Structure

- `/` - selected work and primary entry points.
- `/paintings/` - painting archive.
- `/paintings/{slug}/` - painting detail.
- `/photos/` - photo archive.
- `/photos/{slug}/` - photo detail.
- `/projects/` - project archive.
- `/projects/{slug}/` - project detail.
- `/about/` - artist statement, bio, and contact details.

## Redirects And Aliases

No URL changes are being made in this IA pass, so no aliases are required yet. If title/slug cleanup happens later, add aliases to the affected artwork pages before launch.
