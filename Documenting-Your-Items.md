*Note: remember that you can define annotations at a file level rather than on specific items, which can happen to be very useful when all items from a file share some traits (author, group, and so on...). To do so, please refer to [the according entry](https://github.com/SassDoc/sassdoc/wiki/File-level-annotations) from the wiki.*

## Table of contents

* [Name](#name)
* [Description](#description)
* [@access](#access)
* [@alias](#alias)
* [@author](#author)
* [@deprecated](#deprecated)
* [@example](#example)
* [@group](#group)
* [@ignore](#ignore)
* [@link (@source)](#link-synonym-source)
* [@output](#output)
* [@param (@arg, @argument)](#param-synonyms-arg-argument)
* [@prop](#prop)
* [@requires (@require)](#requires)
* [@returns (@return)](#returns-synonym-return)
* [@see](#see)
* [@since](#since)
* [@throws (@throw, @exception)](#throws-synonym-throw-exception)
* [@todo](#todo)

## Name

Name of the documented item is self parsed, hence `@name` doesn't exist.

## Description

Describes the documented item.

**Example:**

```scss
/**
 * Here is the description
 * On several lines if you will
 */
```

**Notes:**

* Parsed as Markdown.*
* Comes on top of a comment, before any annotation. 

## @access

Defines the access of the documented item. 

**Example:**

```scss
/**
 * @access private
 */

/**
 * @access public
 */
```

**Notes:**

* Either `public` or `private`.
* None is considered `public`.

## @alias

Defines if the documented item is an alias of another item.

**Example:**

```scss
/**
 * @alias other-item
 */
```

**Notes:**

* The other item will automatically have a key named `aliased` containing the name of aliases.

## @author

Describes the author of the documented item.

**Example:**

```scss
/**
 * @author Author's name
 */
```

**Notes:**

* Parsed as Markdown.*
* Multiple `@author` allowed on the same item.

## @deprecated

Defines if the documented item is deprecated.

**Example:**

```scss
/**
 * @deprecated
 */
```

```scss
/**
 * @deprecated Deprecation related message
 */
```

**Notes:**

* Message is optional.
* Parsed as Markdown.*

## @example

Describes a use case for the documented item, with a given language and description if specified.

**Example:**

```scss
/**
 * @example
 * 4 + 2 = 8
 * 4 / 2 = 2
 *
 * @example scss
 * // This is some SCSS code
 *
 * @example scss - Clamp function
 * clamp(42, $min: 13, $max: 37)
 * // 37
 */
```

**Notes:**

* Multiple `@example` allowed on the same item.
* Lines starting with '@' need to be indented to work correctly.
* First word on the same line as `@example` is the language for syntax highlighting.
* Currently supported languages: `css`, `scss`, `markup`, `javascript`. New languages on demand.
* Everything but the first word on the same line as `@example` is the description.
* Hyphen before description is optional.
* Description is parsed as Markdown.*

## @group

Defines to which group (if any) the documented item belongs. 

```scss
/**
 * @group helpers
 */
```

**Notes:**

* All items without `@group` will be gathered in an "undefined" group.
* Groups define the way items are displayed in SassDoc's default theme.
* Groups can be aliased for friendly names from the configuration ([more infos](https://github.com/SassDoc/sassdoc/wiki/Customising-the-View)).

## @ignore

Defines a line which won't be documented. 

**Example:**

```scss
/**
 * @ignore Message
 */
```

**Notes:**

* Multiple `@ignore` allowed on the same item.

## @link (synonym: @source)

Describes a link. 

**Example:**

```scss
/**
 * @link http://some.url
 * @link http://some.url Optional caption
 */
```

**Notes:**

* Caption is optional.
* Multiple `@link` allowed on the same item.

## @output

An equivalent to `@return` for mixins. Provide a description of what's being printed by the mixin.

**Example:**

```scss
/**
 * @output Description
 */
```

**Notes:**

* Description is parsed as Markdown.*
* Has no effect on functions, variables and placeholders in SassDoc default theme.

## @param (synonyms: @arg, @argument)

Describes a parameter of the documented item.

**Example:**

```scss
/**
 * @param {type} $name
 * @param {type | othertype} $name
 * @param {type} $name - description
 * @param {type} $name (default value) - description
 */
```

**Notes:**

* Default value is optional.
* Description is optional. Hyphen before description is optional.
* Description is parsed as Markdown.*
* Multiple types must be separated by pipes (`|`).
* Has no effect on variables and placeholders in SassDoc default theme.


## @prop

Document maps properties, use the dot notation to signify nesting.

**Example:**

```scss
/**
 * @prop {Type} base.default (default) - description
 */
```
**Notes:**

* Description is parsed as Markdown.*
* If `{Type}` is omitted, it will default to `Map` to make it more convenient for nested maps.


## @requires

Defines if the documented item requires any other item. 

**Example:**

```scss
/**
 * @requires item
 * @requires {type} item
 * @requires {type} item - description
 * @requires {type} item description
 * @requires {type} item <link>
 * @requires {type} item description <link>
 */
```

**Notes:**

* Type is optional; default type is `function`.
* Description is optional. Hyphen before description is optional.
* Description is parsed as Markdown.*
* Link is optional.
* Item name can contain `::`, `:`, `.` and/or `/` when item is from an external resource. 
* Link is used as a link if present, else it tries to link to an inner item, else it doesn't have a link.
* If `{type}` is `variable`, then the `$` sign before the variable name is optional. Alongside if there is a `$` sign before the item name, then the `{variable}` type is optional.
* If `{type}` is `placeholder`, then the `%` sign before the placeholder name is optional. Alongside if there is a `%` sign before the item name, then the `{placeholder}` type is optional.
* The other item will automatically have a key named `usedBy` containing the name of function requiring it.
* Multiple `@requires` allowed on the same item.

## @returns (synonym: @return)

Describes the return statement of the documented item.

**Example:**

```scss
/**
 * @returns {type}
 */
```

```scss
/**
 * @returns {type | othertype}
 */
```

```scss
/**
 * @returns {type} description
 */
```

**Notes:**

* Description is optional. Hyphen before description is optional.
* Description is parsed as Markdown.*
* Multiple types must be separated by pipes (`|`).

## @see

Describes an item that is somehow related to the documented item. To describe a dependency, authors should use `@requires` instead.

**Example:**

```scss
/**
 * @see other-item
 * @see {mixin} other-item
 * @see $other-item
 * @see %other-item
 */
```

**Notes:**

* Type is optional; default type is `function`.
* If `{type}` is `variable`, then the `$` sign before the variable name is optional. Alongside if there is a `$` sign before the item name, then the `{variable}` type is optional.
* If `{type}` is `placeholder`, then the `%` sign before the placeholder name is optional. Alongside if there is a `%` sign before the item name, then the `{placeholder}` type is optional.

## @since

Describes the version at which the documented item has been implemented or updated.

**Example:**

```scss
/**
 * @since version
 * @since version description
 */
```

**Notes:**

* Description is optional. Hyphen before description is optional.
* Description is parsed as Markdown.*
* Multiple `@since` allowed on the same item.

## @throws (synonym: @throw, @exception)

Describes the error thrown by the documented item. 

**Example:**

```scss
/**
 * @throws Error related message
 */
```

**Notes:**

* Description is parsed as Markdown.*
* Multiple `@throws` allowed on the same item.

## @todo

Defines any task to do regarding the documented item.

**Example:**

```scss
/**
 * @todo Task to be done
 */
```

**Notes:**

* Description is parsed as Markdown.*
* Multiple `@todo` allowed on the same item.

## @type

Describes the type of a variable.

**Example:**

```scss
/**
 * @type Bool
 */
```

```scss
/**
 * @type Bool | String
 */
```

**Notes:**

* Has no effect on functions, mixins and placeholders in SassDoc default theme.
* Multiple types are separated with pipes (`|`).

---

\* The Markdown parsing is effective in compliant themes, usually by using the Markdown filter from [sassdoc-filter](https://github.com/sassdoc/sassdoc-filter).