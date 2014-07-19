Independently from the theme, it is possible for you to customise the generate documentation with a couple of variables. This configuration is usually defined with a JSON file. 

```json
{
  "display": {
    "access": ["public", "private"],
    "alias": false,
    "watermark": true
   },

  "package": "../package.json"
}
```

* (`Array`) `display.access`: access levels that should be displayed
* (`Boolean`) `display.alias`: enable/disable display of alias items
* (`Boolean`) `display.watermark`: mention to SassDoc in footer (be cool,
  leave it!)
* (`String|Object`) `package`: path to a .json file relative to `view.json`
  (ideally your `package.json`) or directly an object

The package object (either direct or required) should ideally contain:

* `title`: human name of your project
* `name`: package name of your project (in case `title` is not defined)
* `version`: your project's version
* `license`: your project's license
* `homepage`: URL to your project's homepage
* `description`: description of your project

## From the CLI

Use the `-c` or `--config` option to define the path to your JSON file. If the option is not defined, the default configuration will be used.

```sh
sassdoc source/ destination/ -c path/to/config.json
sassdoc source/ destination/ --config path/to/config.json
```

## From the Node API

When using the Node API instead of the CLI, it's easier to use an object from the ground up and to pass it as the 3rd argument to the `documentize` method.

```js
var config = {
  "display": {
    "access": ["public", "private"],
    "alias": false,
    "watermark": true
  },

  "package": "./package.json"
}

var sassdoc = require('sassdoc');
sassdoc.documentize(source, dest, config);
```
