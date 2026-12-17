
<!-- README is generated from README.Rmd, edit ONLY this file if needed. But, after you edit it, you NEED TO KNIT IT BY HAND in order to create the new README.md, which is the thing which is actually used. -->

# Tutorials for *Primer for Bayesian Data Science* <img src="man/figures/ulysses_hex_tutorials.png" align = "right"  width="160">

<!-- badges: start -->

[![R build
status](https://github.com/PPBDS/primer.tutorials/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/PPBDS/primer.tutorials/actions)
<!-- badges: end -->

## About this package

`primer.tutorials` provides the tutorials used in the *[Primer for
Bayesian Data Science](https://ppbds.github.io/primer)*.

## Installation

You can install the development version from
[GitHub](https://github.com/) with:

``` r
# install.packages("remotes")
remotes::install_github("PPBDS/primer.tutorials")
```

For suggested updates during installation, though you do not have to
have the latest versions of packages, it is recommended you update them.
For packages that need compilation, feel free to answer “no”.

Then **restart your R session**.

## Accessing tutorials

The tutorials are [**learnr2**](https://ppbds.github.io/learnr2/) Quarto documents. List them with:

``` r
learnr2::available_tutorials("primer.tutorials")
```

Start one with:

``` r
learnr2::run_tutorial("01-probability", package = "primer.tutorials")
```

The tutorial opens in your browser. Your answers are saved in the browser as you go, so you can complete a tutorial in more than one sitting. When you finish, the last section of the tutorial has a button which downloads your answers.

## Working environments and repo setup

**The primary supported environment is VS Code on GitHub Codespaces,
started from the
[`PPBDS/codespace-starter`](https://github.com/PPBDS/codespace-starter)
devcontainer.** The tutorial text is written assuming this setup. R,
Quarto, and all the dependencies are installed in the container, so
there is nothing to install on your own machine. Two local alternatives
— Positron and VS Code running on your own machine — are supported but
require you to install R, Quarto, and the tutorial packages yourself.

**Before you start any exercise tutorial, create a GitHub repo named
after that tutorial.** Use the tutorial’s *name*, not its number —
`nhanes`, `trains`, `colleges`, `biden`, `shaming`, `nes`, `ces`,
`governors`, `stops`. The repo should be **empty**: do *not* check the
“Add a README” box, do *not* add a `.gitignore`, do *not* add a license.
The tutorial walks you through creating those files once you’re inside
the repo.

### Starting a tutorial on Codespaces (primary)

Go to
[`PPBDS/codespace-starter`](https://github.com/PPBDS/codespace-starter),
click **Use this template → Create a new repository**, and name the new
repository after the tutorial you’re about to do (e.g. `nhanes`). Leave
all the optional boxes unchecked — you want an empty copy of the
template, not one with a README/gitignore/license added on top. Once the
repo is created, open it in a Codespace from the **Code → Codespaces**
button on the repo page. The dev container boots with R and Quarto
already configured; proceed to Exercise 2 of the tutorial inside that
Codespace.

### Starting a tutorial locally (Positron or VS Code)

If you prefer to work on your own machine, install R, Quarto, and
`primer.tutorials` (see the Installation section above). Then create an
empty GitHub repo named after the tutorial (no README, no `.gitignore`,
no license), clone it to your machine with your usual workflow
(`File → New Folder from Git` in Positron; `git clone` followed by
opening the folder in VS Code), and open the repo in your editor.
Proceed to Exercise 2.

Regardless of mode, by the time you reach Exercise 2 you should be
sitting inside an empty repo whose name matches the tutorial.

## Re-installation

Since these tutorials are constantly being updated, it is likely that
updates will come out as you use these tutorials.

If you wish to stay up-to-date with the latest version, it is
recommended that you regularly re-install this tutorial package by
running the following 2 lines of code in your **R Console**:

``` r
remove.packages("primer.tutorials")
remotes::install_github("PPBDS/primer.tutorials")
```

For version updates for dependency packages please follow the same
considerations as discussed above in the Installation section.

And remember to **RESTART YOUR R SESSION** after you re-installed the
package.
