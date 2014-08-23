SassDoc is doing quite a lot of things under the hood. In most cases, you won't have to know anything about it but if you are willing to write your own theme, you might need to understand what's going on. Especially, you'll need to know what is being returned to the view so that you can actually write your templates.

## Terminology

SassDoc uses the word "item" to describe either a variable, a function, a mixin or a placeholder. Technically speaking, an "item" is an object composed of:

* a description defined at the top of the related documentation block comment, before any annotation;
* a context, which is a sub-object containing the item's name, its type (function, variable, mixin, placeholder), and the item's inner code (inside the declaration braces / variable content);
* annotations: both those declared in the related documentation block comment, and those omitted with a default value.

Note that as a matter of simplicity, all annotations are mapped to an array, even those for which having multiple values makes no sense (for instance `@access`).
```javascript
{
  "description": "",
  "context": {
    "name": "",
    "type": "",
    "code": ""
  },
  "access": ["public"],
  "group": [["undefined"]]
}
```

## Sorting

SassDoc will collect all these item and sort them by `type` like this:
```js
{
 "function" : [{item}, {item}],
 "mixin" : [{item}, {item}],
 "placeholder" : [{item}, {item}],
 "variable" : [{item}, {item}]
}
```

## Count

You can access to the number of documented items `data.count`.

## Annotations

## @access

Will just return the string after the annotation as the access level.

```scss
/**
 * @access private
 */
```

An item will look like this:
```js
{
  [...]
  "access" : ["private"]
  [...]
}
```

## @alias

Will list the alias in the `alias` key and add the alias item to the `aliased` key in the referenced item.

```scss
/**
 * @alias other-item
 */
 @mixin alias-for-other-item(){ ... }
```

Item `alias-for-other-item`:
```js
{
  [...]
  "alias" : ["other-item"]
  [...]
}
```

Item `other-item` will look like this:
```js
{
  [...]
  "aliased" : [{
    [...]
    "alias" : ["alias-for-other-item"]
    [...]
  }]
  [...]
}
```


## @author

```scss
/**
 * @author Fabrice Weinberg
 */
```

An item will look like this:
```js
{
  [...]
  "author" : ["Fabrice Weinberg"]
  [...]
}
```

## @deprecated

```scss
/**
 * @deprecated No longer in use
 */
```

An item will look like this:
```js
{
  [...]
  "deprecated" : ["No longer in use"]
  [...]
}
```

## @example

```scss
/**
 * @example scss - basic usage
 * clamp(42, $min: 13, $max: 37)
 * // 37
 */
```

An item will look like this:
```js
{
  [...]
  "example" : [{
    type : "scss",
    description : "basic usage",
    code : "clamp(42, $min: 13, $max: 37)\n // 37"
  }]
  [...]
}
```

## @group (since 1.2.0)

```scss
/**
 * @group Groupname
 */
```

An item will look like this:
```js
{
  [...]
  "group" : [["Groupname"]]
  [...]
}
```
The outer array is for multiple `@group` annotations, the inner
array is a list of possibly nested groups. For now you can assume
there will be only one `@group` and no nesting.

## @ignore

This line will be just ignored.

```scss
/**
 * @ignore Ignore the line
 */
```

An item will look like this:
```js
{
  [...]
  "ignore" : []
  [...]
}
```

## @link (synonym: @source)

```scss
/**
 * @link http://example.com Caption
 */
```

An item will look like this:
```js
{
  [...]
  "link" : [{
    url : "http://example.com",
    caption : "Caption"
  }]
  [...]
}
```

## @output (since 1.3.0)

```scss
/**
 * @output Description of output styles
 */
```

An item will look like this:
```js
{
  [...]
  "output" : ["Description of output styles"]
  [...]
}
```

## @param (synonyms: @arg, @argument)

```scss
/**
 * @param {type} $name (default value) - description
 */
```

An item will look like this:
```js
{
  [...]
  "parameters" : [{
    type : "type",
    name : "name",
    default : "default value",
    description : "description"
  }]
  [...]
}
```

## @prop (since 1.5.0)

```sass
/**
 * @prop {Function} base.default (default) - description
 */
```

```js
{
  [...]
  "prop" : [{
     type : 'Function',
     path : 'base.default',
     default : 'default',
     description : 'description'
   }]
  [...]
}
```

## @requires

The required item will automatically have a key named `usedBy` containing the whole referencing item.

```scss
/**
 * @requires {type} item - description <link>
 */
```

An item will look like this:
```js
{
  [...]
  "requires" : [{
    type : "type",
    name : "item",
    url : "<link>",
    description : "description",
    item : { The whole required item }
  }]
  [...]
}
```

The referenced item will have a `usedBy` key that looks like:
```js
{
  [...]
  "usedBy" : [{
    The whole referencing item
  }]
  [...]
}
```

## @returns (synonym: @return)

```scss
/**
 * @returns {type} $name (default value) - description
 */
```

An item will look like this:
```js
{
  [...]
  "returns" : [{
    type : "type",
    name : "name",
    default : "default value",
    description : "description"
  }]
  [...]
}
```

## @since

Describes the version at which the documented item has been implemented or updated.

**Example:**

```scss
/**
 * @since version description
 */
```

An item will look like this:
```js
{
  [...]
  "since" : [{
    version : "version",
    description : "description"
  }]
  [...]
}
```

## @throws (synonym: @throw, @exception)

```scss
/**
 * @throws Error related message
 */
```

An item will look like this:
```js
{
  [...]
  "throws" : ["Error related message"]
  [...]
}
```

## @todo

```scss
/**
 * @todo Task to be done
 */
```

An item will look like this:
```js
{
  [...]
  "todo" : ["Task to be done"]
  [...]
}
```
## @type

```scss
/**
 * @type bool | string
 */
```

An item will look like this:
```js
{
  [...]
  "type" : ["bool | string"]
  [...]
}
```