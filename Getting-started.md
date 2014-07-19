Getting started with SassDoc is really easy.

1 - Install `sassdoc`

```sh
npm install sassdoc -g
```

2 - Run SassDoc from the CLI

```
sassdoc path/to/source/folder path/to/dest/folder
```

**Beware!** Destination folder gets wiped. Make sure it does not contain any important file.  
Have a look at the [extra options](https://github.com/SassDoc/sassdoc#command-line).

3 - Open the `index.html` file generated at `path/to/dest/folder/index.html`. It should contain your documentation!