# Aphelion Tree-Sitter Grammar - Quick Reference

## File Extension
- `.aphelion` - Aphelion component files

## Basic Structure

```aphelion
<script lang="ts" execution="server|client">
  // TypeScript/JavaScript code
</script>

<script lang="ts" execution="client">
  // Client-side code
</script>

<!-- HTML template -->
<div>Content here</div>
```

## Script Blocks

```aphelion
<!-- Server-side script -->
<script lang="ts" execution="server">
  import { state } from "@aphelion/abstractions/shared/state";
  const message = state("Hello");
  return { message };
</script>

<!-- Client-side script -->
<script lang="ts" execution="client">
  const { message } = await getServerParams();
</script>
```

**Grammar Rule**: `script_block`

## HTML Elements

```aphelion
<!-- Regular element -->
<div class="container">
  <h1>Title</h1>
  <p>Content</p>
</div>

<!-- Self-closing element -->
<img src="/image.png" alt="Image" />

<!-- Nested elements -->
<article>
  <header>...</header>
  <main>...</main>
  <footer>...</footer>
</article>
```

**Grammar Rules**: `element`, `opening_element`, `self_closing_element`

## Components (PascalCase)

```aphelion
<!-- Self-closing component -->
<Button text="Click me" onClick={handleClick} />

<!-- Component with children -->
<Card>
  <CardHeader title="Title" />
  <CardBody>Content</CardBody>
</Card>

<!-- Component with import -->
<CustomButton 
  import="/src/atoms/Button"
  text="Label"
  variant="primary"
/>
```

**Grammar Rule**: `component`

## If/Elif/Else Statements

```aphelion
{#if counter > 5}
  <p>Counter is greater than 5</p>
{:elif counter === 5}
  <p>Counter is exactly 5</p>
{:else}
  <p>Counter is 5 or less</p>
{/if}
```

**Grammar Rules**: `if_statement`, `else_if_block`, `else_block`

## Each Loops

```aphelion
<!-- Basic loop -->
{#each item | items}
  <div>{item}</div>
{/each}

<!-- With index -->
{#each item, index | items}
  <div>{index + 1}. {item}</div>
{/each}

<!-- Complex expression -->
{#each product | filteredProducts.filter(p => p.active)}
  <Product data={product} />
{/each}
```

**Grammar Rule**: `each_statement`

## Await/Then/Catch

```aphelion
{#await fetchData()}
  <p>Loading...</p>
{:then data}
  <p>Data loaded: {data.name}</p>
{:catch error}
  <p>Error: {error.message}</p>
{/await}
```

**Grammar Rules**: `await_statement`, `then_block`, `catch_block`

## Expressions

```aphelion
<!-- Simple variable -->
<p>{message}</p>

<!-- Arithmetic -->
<p>{counter + 1}</p>

<!-- Method call -->
<p>{items.length}</p>

<!-- Ternary -->
<p>{isActive ? 'Active' : 'Inactive'}</p>

<!-- State methods -->
<p>{state.chain((val) => val * 2)}</p>

<!-- Attribute expressions -->
<div class={isActive ? 'active' : ''}>
  {status}
</div>
```

**Grammar Rule**: `expression`

## Event Handlers

```aphelion
<!-- Click event -->
<button on:click={handleClick}>Click</button>

<!-- Change event -->
<input on:change={handleChange} />

<!-- Submit event -->
<form on:submit={handleSubmit}>
  <button type="submit">Submit</button>
</form>

<!-- Multiple events -->
<input 
  on:focus={handleFocus}
  on:blur={handleBlur}
  on:input={handleInput}
/>
```

**Grammar Rule**: `event_handler`

## Directives

```aphelion
<!-- Bind directive -->
<input bind:value={inputValue} />
<input bind:checked={isChecked} />

<!-- Use directive -->
<div use:tooltip="Helpful text">
  Hover me
</div>

<!-- Custom directive -->
<div use:customAction={params}>
  Content
</div>
```

**Grammar Rule**: `directive_attribute`

## Ref Attributes

```aphelion
<!-- Element reference -->
<input ref={inputRef} />
<div ref={containerRef}></div>

<!-- Use in script -->
<script>
  const inputRef = ref();
  onMount(() => {
    inputRef.addEventListener('focus', handleFocus);
  });
</script>
```

**Grammar Rule**: `ref_attribute`

## Import Attributes

```aphelion
<!-- Import component -->
<Button import="/src/atoms/Button" text="Click" />

<!-- Import with path -->
<CustomCard import="/src/components/Card" data={item} />
```

**Grammar Rule**: `import_attribute`

## Slot Elements

```aphelion
<!-- Slot for component composition -->
<div class="card">
  <slot />
</div>

<!-- Named slot (future enhancement) -->
<div class="card">
  <header><slot name="header" /></header>
  <body><slot /></body>
  <footer><slot name="footer" /></footer>
</div>
```

**Grammar Rule**: `slot`

## Comments

```aphelion
<!-- HTML comment -->
{/* JavaScript comment in expression */}

<script>
  // Line comment
  /* Block comment */
</script>
```

**Grammar Rule**: `comment`

## Attributes Reference

| Type | Syntax | Example |
|------|--------|---------|
| Regular | `name="value"` | `class="btn"` |
| Number | `count={5}` | `colspan="2"` |
| Dynamic | `attr={expr}` | `class={active ? 'on' : 'off'}` |
| Event | `on:event={handler}` | `on:click={onClick}` |
| Binding | `bind:prop={var}` | `bind:value={name}` |
| Directive | `dir:name={expr}` | `use:action={opts}` |
| Ref | `ref={var}` | `ref={inputRef}` |
| Import | `import="/path"` | `import="/src/Button"` |

## Common Patterns

### Form Input with Binding
```aphelion
<script>
  const input = state("");
</script>

<input 
  bind:value={input}
  on:change={() => console.log(input.get())}
  placeholder="Type here..."
/>
```

### Conditional Rendering
```aphelion
{#if user}
  <p>Welcome, {user.name}!</p>
  <button on:click={logout}>Logout</button>
{:else}
  <button on:click={login}>Login</button>
{/if}
```

### List Rendering
```aphelion
{#each item, idx | items}
  <div class="item">
    <span class="index">{idx + 1}</span>
    <span class="content">{item.name}</span>
    <button on:click={() => removeItem(idx)}>Remove</button>
  </div>
{/each}
```

### Async Data Fetching
```aphelion
<script>
  const data = state(null);
  
  onMount(async () => {
    const result = await fetch('/api/data');
    data.set(await result.json());
  });
</script>

{#await data}
  <Loading />
{:then result}
  <DataDisplay {result} />
{:catch error}
  <Error message={error.message} />
{/await}
```

### Component Composition
```aphelion
<Card import="/src/components/Card">
  <h2>Title</h2>
  <p>Content goes here</p>
</Card>
```

## Keyword Reference

| Keyword | Use |
|---------|-----|
| `{#if}` | Start conditional block |
| `{:elif}` | Else-if branch |
| `{:else}` | Else branch |
| `{/if}` | End conditional block |
| `{#each}` | Start loop block |
| `{/each}` | End loop block |
| `{#await}` | Start async block |
| `{:then}` | Promise resolution |
| `{:catch}` | Error handling |
| `{/await}` | End async block |

## Attribute Keywords

| Keyword | Purpose |
|---------|---------|
| `on:` | Event binding prefix |
| `bind:` | Two-way binding prefix |
| `use:` | Directive prefix |
| `ref=` | Element reference |
| `import=` | Component import path |
| `lang=` | Script language |
| `execution=` | Script execution context |

## Tips & Tricks

1. **Expressions in attributes**: Use `{expr}` for dynamic values
   ```aphelion
   <div class={isDark ? 'dark' : 'light'}>{title}</div>
   ```

2. **Method chaining**: Full JavaScript support
   ```aphelion
   {items.filter(i => i.active).map(i => i.name).join(', ')}
   ```

3. **State methods**: Use chain() for complex computations
   ```aphelion
   {state.chain((val, dep) => val + dep, [dependency])}
   ```

4. **Nested components**: Import and use in one line
   ```aphelion
   <Button import="/src/atoms/Button" text="Label" />
   ```

5. **Control flow**: Always use proper closing syntax
   ```aphelion
   {#if condition}...{/if}
   {#each}...{/each}
   {#await}...{/await}
   ```

## Syntax Validation

✅ Valid:
```aphelion
<button on:click={handleClick}>Click</button>
<input bind:value={name} />
{#if isVisible}<div>Visible</div>{/if}
```

❌ Invalid:
```aphelion
<!-- Missing closing tag -->
<button>Click

<!-- Unclosed block -->
{#if condition}

<!-- Wrong event syntax -->
<button onclick={handler}>  <!-- Use on:click instead -->

<!-- Mismatched block -->
{#if condition}...{#each}...{/if}
```

## IDE Features Enabled

With this grammar, you get:

- ✅ Syntax highlighting
- ✅ Code folding
- ✅ Symbol navigation
- ✅ Variable scoping
- ✅ Go-to-definition
- ✅ Hover information
- ✅ Code indentation
- ✅ Language injection (TS/JS)

## Related Documentation

- `grammar.js` - Grammar rules definition
- `README_GRAMMAR.md` - Complete reference
- `queries/highlights.scm` - Highlighting rules
- `queries/injections.scm` - Language injection