; ==================== TYPESCRIPT IN SCRIPT BLOCKS ====================
; Inject TypeScript into <script> blocks for syntax highlighting and intellisense

(script_block
  content: (script_content) @injection.content
  (#set! injection.language "typescript"))

; ==================== JAVASCRIPT IN EXPRESSIONS ====================
; Inject JavaScript into {expression} blocks

(expression
  content: (expression_content) @injection.content
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN CONTROL FLOW CONDITIONS ====================
; Inject JavaScript into if/elif conditions

(if_statement
  condition: (expression_content) @injection.content
  (#set! injection.language "javascript"))

(else_if_block
  condition: (expression_content) @injection.content
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN LOOPS ====================
; Inject JavaScript into each loop list expressions and key expressions

(each_statement
  list: (expression_content) @injection.content
  (#set! injection.language "javascript"))

(each_statement
  key: (expression_content) @injection.content
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN ASYNC/AWAIT ====================
; Inject JavaScript into await promise expressions

(await_statement
  promise: (expression_content) @injection.content
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN EVENT HANDLERS ====================
; Inject JavaScript into event handler expressions: on:click={handler}

(event_handler
  handler: (expression
    content: (expression_content) @injection.content)
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN DIRECTIVES ====================
; Inject JavaScript into directive values: bind:value={expression}, use:action={handler}

(directive_attribute
  value: (expression
    content: (expression_content) @injection.content)
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN BINDINGS ====================
; Inject JavaScript into binding expressions: bind:checked={state}

(binding
  value: (expression
    content: (expression_content) @injection.content)
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN REF ATTRIBUTES ====================
; Inject JavaScript into ref expressions: ref={elementRef}

(ref_attribute
  (expression
    content: (expression_content) @injection.content)
  (#set! injection.language "javascript"))

; ==================== JAVASCRIPT IN REGULAR ATTRIBUTES ====================
; Inject JavaScript into dynamic attribute values: class={computedClass}

(regular_attribute
  value: (expression
    content: (expression_content) @injection.content)
  (#set! injection.language "javascript"))
