# Fsdx Themes

I use
[doom-moonlight-theme](https://github.com/doomemacs/themes/blob/master/themes/doom-moonlight-theme.el)
as my dark theme and
[doom-solarized-light-theme](https://github.com/doomemacs/themes/blob/master/themes/doom-solarized-light-theme.el)
as my light theme.

I enjoy using them but I want to add various personal preferences and
add faces for packages I'm using.

So I take this two themes out of doom-themes package and make some
modification.

## Screenshot

Here are the screenshots with `emacs -Q -l example/tryout.el`.

fsdx-moonlight-theme:

![screenshot of fsdx-moonlight-theme](screenshots/fsdx-moonlight-theme.png)

fsdx-solarized-light-theme:

![screenshot of fsdx-solarized-light-theme](screenshots/fsdx-solarized-light-theme.png)

## Try out

You simply try these thmese out by cloning this repository and load
`examples/tryout.el` with emacs.

```sh
git clone repository_url
cd fsdx-themes/
emacs -l examples/tryout.el
```

## Installation

Now this package is not in any packages repositories, so you have to
download the repository and put it into your load-path manually.
