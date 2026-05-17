# Tree-Sitter Grammar for Aphelion

This directory contains the Tree-Sitter grammar definition for the **Aphelion** full-stack framework. Tree-Sitter enables syntax highlighting, code navigation, and language features in code editors like Zed, Neovim, Emacs, and others.

## Overview

Aphelion is a modern full-stack framework that combines HTML templates with TypeScript/JavaScript logic in a single file format (`.aphelion`). The Tree-Sitter grammar parses this hybrid syntax into a structured syntax tree.

## File Structure

```
tree-sitter/
├── grammar.js              # Main grammar definition
├── tree-sitter.json        # Grammar metadata and configuration
├── package.json            # NPM package configuration
├── queries/
│   ├── highlights.scm      # Syntax highlighting rules
│   ├── injections.scm      # Language injection (TS/JS)
│   ├── indents.scm         # Indentation rules
│   ├── locals.scm          # Variable scoping
│   ├── tags.scm            # Symbol navigation
│   └── folds.scm           # Code folding
└── src/
    ├── grammar.json        # Compiled grammar (auto-generated)
    └── tree_sitter/        # C bindings (auto-generated)
```

## Aphelion Syntax

### 1. Script Blocks

Script blocks contain TypeScript/JavaScript code that runs on either the server or client.

```aphelion
<script lang="ts" execution="server">
  import { state } from "@aphelion/abstractions/shared/state";
  
  const message = state("Hello from server");
  return { message };
</script>

<script lang="ts" execution="client">
  import { getServerParams } from "@aphelion/abstractions/client/params";
  
  const { message } = await getServerParams();
</script>
```

**Grammar Rule:** `script_block`
- Starts with `<script`
- Can have attributes: `lang`, `execution`
- Content is injected as TypeScript
- Ends with `</script>`

### 2. HTML Elements

Standard HTML elements with optional attributes and children.

```aphelion
<div class="container">
  <h1>Title</h1>
  <p>Content</p>
</div>

<button on:click={handleClick}>Click me</button>

<img src="/image.png" alt="Image" />
```

**Grammar Rules:** `element`, `opening_element`, `self_closing_element`
- Tag name: lowercase alphanumeric with hyphens (`div`, `my-element`)
- Attributes support various formats
- Self-closing tags end with `/>`

### 3. Components

Reusable components with PascalCase names.

```aphelion
<Button text="Click me" onClick={handleClick} />

<CustomParagraph 
  import="/src/components/CustomParagraph"
  prop="value"
/>
```

**Grammar Rule:** `component`
- Component names: PascalCase (`Button`, `MyComponent`)
- Can be self-closing
- Can have `import` attribute to specify component path

### 4. Template Control Flow

#### If/Elif/Else Statements

```aphelion
{#if counter > 5}
  <p>Counter is greater than 5</p>
{:elif counter === 5}
  <p>Counter is exactly 5</p>
{:else}
  <p>Counter is 5 or less</p>
{/if}
```

**Grammar Rules:** `if_statement`, `else_if_block`, `else_block`
- Conditions are JavaScript expressions
- Support multiple `:elif` branches
- Optional `:else` block

#### Each Loops

```aphelion
{#each item, index | items}
  <div>{index}. {item}</div>
{/each}
```

**Grammar Rule:** `each_statement`
- Item variable: the current iteration value
- Optional index variable
- List expression: what to iterate over (JavaScript)

#### Await Blocks

```aphelion
{#await fetchData()}
  <p>Loading...</p>
{:then data}
  <p>Data: {data}</p>
{:catch error}
  <p>Error: {error.message}</p>
{/await}
```

**Grammar Rules:** `await_statement`, `then_block`, `catch_block`
- Promise expression evaluated
- Optional `:then` with value
- Optional `:catch` with error

### 5. Expressions

JavaScript expressions embedded in templates.

```aphelion
<p>{message}</p>
<p>{counter + 1}</p>
<p>{state.chain((val) => val * 2)}</p>
<span class={isActive ? 'active' : 'inactive'}>
  Status
</span>
```

**Grammar Rule:** `expression`
- Wrapped in curly braces `{}`
- Contains JavaScript expressions
- Injected as JavaScript for syntax highlighting

### 6. Attributes

Various attribute types for customization and reactivity.

#### Regular Attributes

```aphelion
<div id="main" class="container" data-value="123"></div>
```

#### Event Handlers

```aphelion
<button on:click={handleClick}>Click</button>
<input on:change={handleChange} />
<form on:submit={handleSubmit}></form>
```

**Grammar Rule:** `event_handler`
- Format: `on:eventName={handler}`
- Handler is a JavaScript expression

#### Directives

```aphelion
<div bind:value={inputValue}></div>
<input bind:checked={isChecked} />
<div use:action={params}></div>
```

**Grammar Rule:** `directive_attribute`
- Format: `directiveName:propertyName={expression}`

#### Ref Attributes

```aphelion
<input ref={inputRef} />
<div ref={containerRef}></div>
```

**Grammar Rule:** `ref_attribute`
- Format: `ref={refVariable}`
- Creates reference to DOM element

#### Import Attributes

```aphelion
<Button import="/src/atoms/Button" text="Click" />
<CustomComponent import="/src/components/Custom" prop="value" />
```

**Grammar Rule:** `import_attribute`
- Specifies path to component file

### 7. Slot Elements

For component composition.

```aphelion
<div class="card">
  <slot />
</div>
```

**Grammar Rule:** `slot`

### 8. Comments

```aphelion
<!-- HTML comment -->

{/* JavaScript comment inside expression */}

<script>
  // TypeScript comment
  /* Multi-line TypeScript comment */
</script>
```

**Grammar Rule:** `comment`
- HTML comments: `<!-- -->`
- Line comments: `//`
- Block comments: `/* */`

## Grammar Rules Reference

### Core Rules

| Rule | Description |
|------|-------------|
| `source_file` | Entry point - contains zero or more nodes |
| `_node` | Any content node (private rule) |
| `script_block` | TypeScript/JavaScript block |
| `template_block` | Template control flow (if/each/await) |
| `element` | HTML element |
| `component` | Framework component |
| `expression` | JavaScript expression `{}` |
| `text` | Plain text content |
| `slot` | Component slot |

### Template Logic Rules

| Rule | Description |
|------|-------------|
| `if_statement` | If/elif/else block |
| `else_if_block` | Elif branch |
| `else_block` | Else branch |
| `each_statement` | Loop block |
| `await_statement` | Async/await block |
| `then_block` | Promise resolution |
| `catch_block` | Error handling |

### Attribute Rules

| Rule | Description |
|------|-------------|
| `attribute` | Any attribute type |
| `regular_attribute` | Standard HTML attribute |
| `event_handler` | Event binding (on:event) |
| `directive_attribute` | Directive (bind:, use:, etc.) |
| `ref_attribute` | Reference binding (ref=) |
| `import_attribute` | Component import (import=) |
| `binding` | Two-way binding (bind:prop) |

### Literal Rules

| Rule | Description |
|------|-------------|
| `tag_name` | HTML tag name (lowercase) |
| `component_name` | Component name (PascalCase) |
| `identifier` | Variable/function name |
| `expression_content` | JavaScript in expressions |
| `script_content` | TypeScript in script blocks |
| `string` | String literal (", ', `) |
| `number` | Numeric literal |

## Syntax Highlighting

The `queries/highlights.scm` file defines how different syntax elements are colored.

### Highlight Groups

- `@keyword` - Keywords
- `@keyword.control` - Control flow (if, each, await)
- `@tag` - HTML tag names
- `@type` - Component names (PascalCase)
- `@attribute` - Attribute names
- `@string` - String literals
- `@number` - Numeric literals
- `@variable` - Variable names
- `@function.method` - Event handler names
- `@property` - Object properties
- `@comment` - Comments
- `@punctuation.bracket` - Brackets: `<`, `>`, `{`, `}`
- `@punctuation.delimiter` - Delimiters: `,`, `:`, `|`
- `@operator` - Operators: `=`, `|`

## Language Injection

The `queries/injections.scm` file injects TypeScript/JavaScript syntax highlighting into appropriate contexts.

### Injected Contexts

1. **Script Blocks** → TypeScript
   ```aphelion
   <script lang="ts" execution="server">
     // Full TypeScript syntax highlighting
   </script>
   ```

2. **Expressions** → JavaScript
   ```aphelion
   <p>{counter + 1}</p>
   ```

3. **Conditions** → JavaScript
   ```aphelion
   {#if state.count > 0}...{/if}
   ```

4. **Event Handlers** → JavaScript
   ```aphelion
   <button on:click={handleClick}>
   ```

5. **Bindings** → JavaScript
   ```aphelion
   <input bind:value={inputValue} />
   ```

## Variable Scoping

The `queries/locals.scm` file tracks variable definitions and references for goto-definition, hover information, and rename refactoring.

### Scope Definitions

- **Script blocks** create their own scope
- **Each loops** define `item` and `index` variables
- **Await blocks** define value (`:then`) and error (`:catch`) variables
- **If statements** create child scopes

## Code Navigation

The `queries/tags.scm` file enables symbol navigation in the outline/breadcrumb.

### Tagged Symbols

- Script blocks (by execution context)
- Components (by name)
- HTML elements with IDs
- Event handlers
- Bindings and refs
- Slot elements

## Indentation Rules

The `queries/indents.scm` file maintains proper indentation.

### Indentation Triggers

- Opening `<` increases indent
- `>` after tag name increases indent
- `{#if`, `{#each`, `{#await` increase indent
- Closing tags `</`, `{/if}`, `{/each}`, `{/await}` decrease indent

## Code Folding

The `queries/folds.scm` file defines foldable regions.

### Foldable Sections

- Script blocks
- HTML elements
- Components
- If/elif/else branches
- Each loops
- Await/then/catch blocks
- Comments

## Building the Grammar

### Prerequisites

```bash
npm install
```

### Generate Parser

```bash
npm run prestart
```

This compiles `grammar.js` to `src/grammar.json` and generates C bindings.

### Test the Grammar

```bash
npm test
```

### Run Playground

```bash
npm start
```

Opens an interactive tree-sitter playground for testing.

## Integration with Editors

### Zed

Add to `~/.config/zed/settings.json`:

```json
{
  "languages": {
    "aphelion": {
      "grammar": "aphelion"
    }
  }
}
```

### Neovim

Add to `init.lua`:

```lua
local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
parser_config.aphelion = {
  install_info = {
    url = "https://github.com/tree-sitter/tree-sitter-aphelion",
    files = { "src/parser.c" },
    branch = "main",
  },
  filetype = "aphelion",
}
```

### Emacs

Add to `init.el`:

```elisp
(add-to-list 'tree-sitter-major-modes '(aphelion-mode . aphelion))
```

## Development

### Adding New Syntax

1. Update `grammar.js` with new rules
2. Run `npm run prestart` to regenerate parser
3. Add highlight rules to `queries/highlights.scm`
4. Add injection rules if needed to `queries/injections.scm`
5. Test with `npm start`

### Debugging

Use the playground (`npm start`) to:
- Visualize the parse tree
- Test new grammar rules
- Inspect highlight positions
- Verify injection boundaries

## Resources

- [Tree-Sitter Documentation](https://tree-sitter.github.io/tree-sitter/)
- [Tree-Sitter Query Language](https://tree-sitter.github.io/tree-sitter/syntax-highlighting)
- [Aphelion Documentation](https://github.com/your-repo/aphelion)

## License

MIT - See LICENSE file

## Author

Elias Binder <elias.binder@binder-innovations.de>