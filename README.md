# Kronako Hugo Source

This repository contains the Hugo source for `jacobgiberson.com`.

## Local Development

Run the local development server with draft content enabled:

```sh
hugo server -D
```

The default local URL is `http://localhost:1313/`.

## Production Build

Build the production site with:

```sh
hugo
```

The generated site outputs to `public/` by default. The current publishing path remains the sibling `jakegibs617.github.io` repository for GitHub Pages output until the deployment workflow is revisited later in the redesign.

## Deploy To GitHub Pages

The generated output destination for this phase is the sibling Pages repository:

```text
../jakegibs617.github.io
```

Preview the production output without touching the Pages repository:

```sh
hugo --cleanDestinationDir --ignoreCache
```

Build the production site into the Pages repository:

```sh
./scripts/deploy-pages.sh
```

Then review and commit the generated output separately:

```sh
cd ../jakegibs617.github.io
git status --short
git diff --stat
git add .
git commit -m "Publish redesigned site"
```

The source repository and generated Pages repository should be committed independently. Push both repositories only after reviewing the local build and generated diff.

## Creating Content

Create new content with Hugo archetypes:

```sh
hugo new paintings/example-title.md
hugo new photos/example-title.md
hugo new projects/example-title.md
```

## Notes

- create dir in layouts for projects and define list for that project

-Lightbox shortcodes:

<!--
The shortcode uses named arguments because I wanted some of them (such as width and center) to be optional. The arguments are:

name: Required argument which is the name of the image resource to load. Note: To tell Hugo to search for any file that includes the name and return the first hit, use wildcards, as in the example below.

title: The title of the image. Used by the alt tag and by Lightbox.

width: An optional width to override the element’s width.

class: An optional argument to add a custom class to the figure.

centered: An optional argument which, if it exists and has any value, will wrap the image and link in a div with a center class. -->
