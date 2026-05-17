module.exports = grammar({
  name: 'aphelion',

  extras: $ => [
    /\s/,
    $.comment
  ],

  rules: {
    // Entry point - a file contains multiple nodes
    source_file: $ => repeat($._node),

    // A node can be a script block, template block, element, expression, or text
    _node: $ => choice(
      $.script_block,
      $.template_block,
      $.element,
      $.component,
      $.expression,
      $.slot,
      $.text
    ),

    // ==================== SCRIPT BLOCKS ====================
    // Handles: <script lang="ts" execution="server|client"> ... </script>
    script_block: $ => seq(
      '<script',
      repeat($.attribute),
      '>',
      field('content', optional($.script_content)),
      '</script>'
    ),

    // Everything between script tags - will be injected as TypeScript
    // Match any character (including newlines) until we reach </script>
    script_content: $ => /[\s\S]*/,

    // ==================== TEMPLATE LOGIC (Control Flow) ====================
    template_block: $ => choice(
      $.if_statement,
      $.each_statement,
      $.await_statement
    ),

    // {#if condition} ... {:elif} ... {:else} ... {/if}
    if_statement: $ => seq(
      '{#if',
      field('condition', $.expression_content),
      '}',
      repeat($._node),
      repeat($.else_if_block),
      optional($.else_block),
      '{/if}'
    ),

    else_if_block: $ => seq(
      '{:elif',
      field('condition', $.expression_content),
      '}',
      repeat($._node)
    ),

    else_block: $ => seq(
      '{:else}',
      repeat($._node)
    ),

    // {#each item, index (key_expression) | list}
    each_statement: $ => seq(
      '{#each',
      field('item', $.identifier),
      optional(seq(',', field('index', $.identifier))),
      optional(seq(
        '(',
        field('key', $.expression_content),
        ')'
      )),
      '|',
      field('list', $.expression_content),
      '}',
      repeat($._node),
      '{/each}'
    ),

    // {#await promise} ... {:then value} ... {:catch error} ... {/await}
    await_statement: $ => seq(
      '{#await',
      field('promise', $.expression_content),
      '}',
      repeat($._node),
      optional($.then_block),
      optional($.catch_block),
      '{/await}'
    ),

    then_block: $ => seq(
      '{:then',
      optional(field('value', $.identifier)),
      '}',
      repeat($._node)
    ),

    catch_block: $ => seq(
      '{:catch',
      optional(field('error', $.identifier)),
      '}',
      repeat($._node)
    ),

    // ==================== ELEMENTS ====================
    // HTML elements and components
    element: $ => choice(
      seq(
        field('opening_element', $.opening_tag),
        repeat($._node),
        field('closing_element', $.closing_tag)
      ),
      $.self_closing_element
    ),

    opening_tag: $ => seq(
      '<',
      field('name', $.tag_name),
      repeat($.attribute),
      '>'
    ),

    closing_tag: $ => seq(
      '</',
      field('name', $.tag_name),
      '>'
    ),

    self_closing_element: $ => seq(
      '<',
      field('name', $.tag_name),
      repeat($.attribute),
      '/>'
    ),

    // ==================== COMPONENTS ====================
    // PascalCase components
    component: $ => choice(
      seq(
        field('opening_element', $.component_opening_tag),
        repeat($._node),
        field('closing_element', $.component_closing_tag)
      ),
      $.component_self_closing_element
    ),

    component_opening_tag: $ => seq(
      '<',
      field('name', $.component_name),
      repeat($.attribute),
      '>'
    ),

    component_closing_tag: $ => seq(
      '</',
      field('name', $.component_name),
      '>'
    ),

    component_self_closing_element: $ => seq(
      '<',
      field('name', $.component_name),
      repeat($.attribute),
      '/>'
    ),

    component_name: $ => /[A-Z][a-zA-Z0-9]*/,

    // ==================== SLOT ====================
    slot: $ => choice(
      seq(
        '<slot',
        repeat($.attribute),
        '>'
      ),
      seq(
        '<slot',
        repeat($.attribute),
        '/>'
      )
    ),

    // ==================== ATTRIBUTES ====================
    attribute: $ => choice(
      $.directive_attribute,
      $.event_handler,
      $.binding,
      $.ref_attribute,
      $.import_attribute,
      $.regular_attribute
    ),

    // Regular attributes: class="value", lang="ts", execution="server", prop={expr}
    regular_attribute: $ => seq(
      field('name', $.attribute_name),
      optional(seq(
        '=',
        field('value', choice($.expression, $.string, $.identifier, $.number))
      ))
    ),

    // Event handlers: on:click={handler}, on:change={handler}
    event_handler: $ => seq(
      'on',
      ':',
      field('event', $.identifier),
      '=',
      field('handler', $.expression)
    ),

    // Directives: bind:value={var}, bind:checked={state}
    directive_attribute: $ => seq(
      field('directive', $.identifier),
      ':',
      field('name', $.identifier),
      optional(seq(
        '=',
        field('value', choice($.expression, $.string))
      ))
    ),

    // Ref attributes: ref={varName} or ref={refObject}
    ref_attribute: $ => seq(
      'ref',
      '=',
      $.expression
    ),

    // Import attributes: import="/src/atoms/Button"
    import_attribute: $ => seq(
      'import',
      '=',
      field('path', $.string)
    ),

    // Binding: bind:value={state}, bind:checked={isChecked}
    binding: $ => seq(
      'bind',
      ':',
      field('property', $.identifier),
      optional(seq(
        '=',
        field('value', $.expression)
      ))
    ),

    attribute_name: $ => /[a-zA-Z_][a-zA-Z0-9_:-]*/,

    // ==================== EXPRESSIONS ====================
    // {expression} or {state.chain(...)} or {value1 + value2}
    expression: $ => seq(
      '{',
      field('content', $.expression_content),
      '}'
    ),

    // Match everything up to closing brace
    expression_content: $ => /[^}]*/,

    // ==================== LITERALS ====================
    tag_name: $ => /[a-z][a-z0-9-]*/,

    identifier: $ => /[a-zA-Z_$][a-zA-Z0-9_$]*/,

    number: $ => /\d+(\.\d+)?/,

    string: $ => choice(
      seq('"', /[^"\\]*(?:\\.[^"\\]*)*/, '"'),
      seq("'", /[^'\\]*(?:\\.[^'\\]*)*/, "'")
    ),

    text: $ => /[^<{}\s][^<{}]*|[^<{}\s]/,

    // ==================== COMMENTS ====================
    comment: $ => token(choice(
      seq('//', /[^\n]*/),
      seq('/*', /[\s\S]*/, '*/'),
      seq('<!--', /[\s\S]*/, '-->')
    ))
  }
});
