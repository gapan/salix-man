# salix-man

The `salix` manual page, a guide to the essentials of administering your
Salix Operating System.

The man page is written with [txt2tags](https://txt2tags.org/). The source
is in `src/salix.t2t`.

## Requirements

You need txt2tags to build the man page. Running txt2tags requires python
and gettext.

## Installation

Build the man page and install it (as root):

```
$ make
# make install
```

Once installed, you can read it with:

```
$ man salix
```

## License

See the [COPYING](COPYING) file.
