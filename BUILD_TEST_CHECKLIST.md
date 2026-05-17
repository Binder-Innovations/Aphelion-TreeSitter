# Aphelion Tree-Sitter Build & Test Checklist

## Pre-Build Verification

### ✓ Dependencies
- [ ] Node.js or Bun installed
- [ ] tree-sitter-cli available (`npm list tree-sitter-cli`)
- [ ] Python 3.x installed (for some bindings)
- [ ] C compiler available (gcc, clang)

### ✓ File Structure
- [ ] `grammar.js` exists and is valid
- [ ] `tree-sitter.json` exists and is valid
- [ ] `queries/` directory exists with:
  - [ ] `highlights.scm`
  - [ ] `injections.scm`
  - [ ] `indents.scm`
  - [ ] `locals.scm`
  - [ ] `tags.scm`
  - [ ] `folds.scm`
- [ ] `package.json` is configured correctly
- [ ] `Makefile` is in place

### ✓ Grammar Validation
- [ ] No syntax errors in `grammar.js`
- [ ] All referenced rules are defined
- [ ] No circular dependencies in rules
- [ ] All string patterns are valid regex

## Build Process

### ✓ Step 1: Install Dependencies
```bash
cd aphelion-extension/tree-sitter
bun install
# OR
npm install
```
- [ ] Dependencies installed without errors
- [ ] node_modules directory created
- [ ] tree-sitter-cli is available

### ✓ Step 2: Generate Parser
```bash
bun run prestart
# OR
tree-sitter generate
```
- [ ] Grammar JSON generated in `src/grammar.json`
- [ ] Parser C code generated in `src/parser.c`
- [ ] No parser generation errors
- [ ] Generated files are valid C code

### ✓ Step 3: Build Wasm (Optional)
```bash
tree-sitter build --wasm
```
- [ ] WASM binary generated
- [ ] No linking errors
- [ ] Wasm file is reasonable size (< 5MB)

### ✓ Step 4: Compile Native Bindings
```bash
npm install
```
- [ ] C bindings compile without errors
- [ ] No compiler warnings (or acceptable warnings)
- [ ] Node.js binding available

## Grammar Testing

### ✓ Basic Syntax Tests

#### Script Blocks
- [ ] Parse: `<script lang="ts" execution="server">...</script>`
- [ ] Parse: `<script lang="ts" execution="client">...</script>`
- [ ] Parse: Empty script blocks
- [ ] Parse: Script with attributes

#### HTML Elements
- [ ] Parse: `<div>content</div>`
- [ ] Parse: Self-closing: `<img />`
- [ ] Parse: Nested elements
- [ ] Parse: Void elements (img, input, br, hr)

#### Components
- [ ] Parse: `<Button text="label" />`
- [ ] Parse: Component with import: `<Button import="/path" />`
- [ ] Parse: PascalCase component names
- [ ] Reject: lowercase components (should parse as elements)

#### Template Logic
- [ ] Parse: `{#if condition}...{/if}`
- [ ] Parse: `{#if}...{:elif}...{:else}...{/if}`
- [ ] Parse: `{#each item | list}...{/each}`
- [ ] Parse: `{#each item, index | list}...{/each}`
- [ ] Parse: `{#await promise}...{:then}...{:catch}...{/await}`

#### Expressions
- [ ] Parse: Simple: `{variable}`
- [ ] Parse: Complex: `{a + b * c}`
- [ ] Parse: Method calls: `{obj.method()}`
- [ ] Parse: State chains: `{state.chain((v) => v * 2)}`

#### Attributes
- [ ] Parse: Regular: `class="btn"`
- [ ] Parse: Event: `on:click={handler}`
- [ ] Parse: Binding: `bind:value={state}`
- [ ] Parse: Directive: `use:action={params}`
- [ ] Parse: Ref: `ref={element}`
- [ ] Parse: Import: `import="/path"`

#### Comments
- [ ] Parse: HTML: `<!-- comment -->`
- [ ] Parse: Line: `// comment`
- [ ] Parse: Block: `/* comment */`

### ✓ Complex Scenarios

#### Nested Structures
- [ ] Elements within loops: `{#each}...<div>...{/each}`
- [ ] Conditionals within elements
- [ ] Multiple blocks in sequence
- [ ] Mixed script and template blocks

#### Real-World Examples
- [ ] Parse: `aphelion-demo/src/atoms/Button.aphelion`
- [ ] Parse: `aphelion-demo/src/components/CustomParagraph.aphelion`
- [ ] Parse: `aphelion-demo/src/routes/page.aphelion`
- [ ] Parse: `aphelion-demo/src/routes/middleware.aphelion`

### ✓ Error Cases
- [ ] Unclosed tags: `<div>` without `</div>`
- [ ] Mismatched blocks: `{#if}...{/each}` (should fail gracefully)
- [ ] Invalid syntax: `on::click={handler}`
- [ ] Incomplete expressions: `{`
- [ ] All errors should not crash parser

## Query File Testing

### ✓ Highlights Testing
```bash
tree-sitter highlight aphelion-demo/src/atoms/Button.aphelion
```
- [ ] Output contains highlight annotations
- [ ] Keywords highlighted correctly
- [ ] Tags highlighted as `@tag`
- [ ] Components highlighted as `@type`
- [ ] Strings highlighted as `@string`
- [ ] Comments highlighted as `@comment`

### ✓ Injections Testing
- [ ] TypeScript in script blocks is injected
- [ ] JavaScript in expressions is injected
- [ ] Conditions are injected as JavaScript
- [ ] Event handlers are injected as JavaScript
- [ ] Bindings are injected as JavaScript
- [ ] Language info included in output

### ✓ Indentation Testing
- [ ] Script blocks indent properly
- [ ] Elements indent children correctly
- [ ] Control flow blocks indent correctly
- [ ] Nested structures maintain indentation
- [ ] Closing tags dedent properly

### ✓ Scoping Testing
- [ ] Variables defined in loops tracked
- [ ] Index variables recognized
- [ ] Promise values recognized
- [ ] Error variables recognized
- [ ] Scope boundaries correct

### ✓ Symbol Navigation Testing
- [ ] Script blocks appear in outline
- [ ] Components appear in outline
- [ ] Event handlers tagged correctly
- [ ] Elements with IDs tagged
- [ ] Bindings tagged as properties

### ✓ Folding Testing
- [ ] Script blocks foldable
- [ ] Elements foldable
- [ ] Control blocks foldable
- [ ] Fold points correctly positioned

## Integration Testing

### ✓ Zed Integration
- [ ] Grammar loads in Zed
- [ ] `.aphelion` files recognized
- [ ] Syntax highlighting works
- [ ] Code folding works
- [ ] Symbol navigation works
- [ ] Hover information appears

### ✓ Neovim Integration
- [ ] Parser installed in nvim-treesitter
- [ ] Highlighting works in terminal
- [ ] Code folding works
- [ ] Symbol navigation works

### ✓ VS Code Integration
- [ ] Extension loads
- [ ] Syntax highlighting works
- [ ] Symbol outline works
- [ ] Code folding works

## Performance Testing

### ✓ File Parsing Performance
- [ ] Small file (< 1KB): Parse in < 10ms
- [ ] Medium file (10-50KB): Parse in < 100ms
- [ ] Large file (> 100KB): Parse in < 500ms
- [ ] No memory leaks on repeated parsing

### ✓ Incremental Parsing
- [ ] Single character change parsed quickly
- [ ] Minimal re-parse of unchanged regions
- [ ] Memory usage stays constant

## Documentation Testing

### ✓ README Accuracy
- [ ] Code examples are valid Aphelion syntax
- [ ] Grammar rules correctly documented
- [ ] File extensions match implementation
- [ ] Highlighting groups accurate
- [ ] Integration steps correct

### ✓ Quick Reference Accuracy
- [ ] Patterns match grammar
- [ ] Examples are valid
- [ ] Syntax accurate
- [ ] Rules consistent

## Binding Testing

### ✓ Node.js Binding
```bash
npm test
```
- [ ] Tests compile without errors
- [ ] All tests pass
- [ ] Binding loads correctly
- [ ] Parser works through binding

### ✓ Optional: Python Binding
- [ ] Python bindings compile (if configured)
- [ ] Python tests pass (if configured)

### ✓ Optional: Rust Binding
- [ ] Rust bindings compile (if configured)
- [ ] Rust tests pass (if configured)

## Regression Testing

### ✓ Previous Features
- [ ] All previous grammar rules still work
- [ ] No new errors introduced
- [ ] Performance maintained
- [ ] Highlighting still correct

### ✓ Edge Cases
- [ ] Empty file: `""` - parses to empty source_file
- [ ] Only whitespace: `"   \n  "` - parses without error
- [ ] Only comments: `"<!-- comment -->"` - parses correctly
- [ ] Mixed valid/invalid: Recovers gracefully

## Final Validation

### ✓ File Integrity
- [ ] No duplicate rules
- [ ] No undefined rule references
- [ ] All rules reachable from source_file
- [ ] No circular rule dependencies

### ✓ Query Integrity
- [ ] No undefined captures in highlights.scm
- [ ] No undefined fields in queries
- [ ] All node types referenced exist
- [ ] Query syntax is valid

### ✓ Configuration Integrity
- [ ] tree-sitter.json is valid JSON
- [ ] All file extensions configured
- [ ] All bindings listed
- [ ] Version numbers consistent
- [ ] Metadata complete

## Deployment Checklist

### ✓ Pre-Deployment
- [ ] All tests passing
- [ ] No compiler warnings
- [ ] Documentation complete
- [ ] Examples verified
- [ ] Performance acceptable

### ✓ Publishing
- [ ] Version number incremented
- [ ] CHANGELOG updated (if applicable)
- [ ] License file present
- [ ] README complete
- [ ] Package.json updated

### ✓ Distribution
- [ ] npm package ready (if publishing)
- [ ] Zed extension ready (if needed)
- [ ] Prebuilds included (if needed)
- [ ] Installation instructions accurate

## Post-Deployment

### ✓ Monitoring
- [ ] Check for user reports
- [ ] Monitor build times
- [ ] Track grammar updates needed
- [ ] Gather feedback

### ✓ Maintenance
- [ ] Update for new Aphelion features
- [ ] Fix reported bugs
- [ ] Improve performance
- [ ] Add new test cases

## Quick Test Commands

```bash
# Full test suite
npm run prestart && tree-sitter test

# Parse and highlight a file
tree-sitter highlight aphelion-demo/src/atoms/Button.aphelion

# Interactive playground
tree-sitter playground

# Generate parser only
tree-sitter generate

# Build WASM
tree-sitter build --wasm

# Run Node.js tests
npm test
```

## Common Issues & Solutions

### Issue: Parser won't generate
**Solution**: Check `grammar.js` syntax, ensure all rules are defined

### Issue: Query syntax errors
**Solution**: Validate query files with tree-sitter or check documentation

### Issue: Highlights not appearing
**Solution**: Ensure highlights.scm has correct capture names

### Issue: Injections not working
**Solution**: Verify field names match grammar definition

### Issue: Performance issues
**Solution**: Check for inefficient patterns in grammar rules

### Issue: Compilation errors
**Solution**: Ensure C compiler installed and tree-sitter-cli version compatible

## Sign-Off

- [ ] All checklist items completed
- [ ] No blocking issues remaining
- [ ] Documentation verified
- [ ] Examples tested
- [ ] Ready for production

**Build Date**: ________________
**Tested By**: ________________
**Version**: 0.1.0
**Status**: ✅ Ready / ⏳ In Progress / ❌ Issues Found

---

## Notes
(Use this section to document any issues encountered and their resolutions)

_____________________________________________________
_____________________________________________________
_____________________________________________________
