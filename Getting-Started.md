Getting started with SassDoc is really easy.

1 - Install SassDoc.

```sh
npm install sassdoc -g
```

2 - Document your items as specified in the [wiki](https://github.com/SassDoc/sassdoc/wiki/Documenting-your-items). The syntax is pretty close to JSDoc although we took some liberty with it.

3 - Run SassDoc from the CLI (with [extra options](https://github.com/SassDoc/sassdoc#command-line) if you want).

```
sassdoc path/to/source/folder path/to/dest/folder
```

**Beware!** Destination folder gets wiped. Make sure it does not contain any important file.  

4 - Open the `index.html` file generated at `path/to/destination/folder/index.html`. It should contain your documentation!

5 - What about [customising the view](https://github.com/SassDoc/sassdoc/wiki/Customising-the-View) a little bit?
