; ==================== KEYWORDS & CONTROL FLOW ====================
; Template control flow keywords are matched in context
; They appear naturally in the AST through if_statement, each_statement, etc.

; Script tag keywords
(script_block "<script" @keyword)
(script_block "</script>" @keyword)

; ==================== HTML ELEMENTS ====================
; HTML tag names (lowercase)
(opening_tag
  "<" @punctuation.bracket
  name: (tag_name) @tag
  ">" @punctuation.bracket)

(self_closing_element
  "<" @punctuation.bracket
  name: (tag_name) @tag
  "/>" @punctuation.bracket)

(closing_tag
  "</" @punctuation.bracket
  name: (tag_name) @tag
  ">" @punctuation.bracket)

; ==================== COMPONENTS ====================
; Component names (PascalCase)
(component_opening_tag
  "<" @punctuation.bracket
  name: (component_name) @type
  ">" @punctuation.bracket)

(component_self_closing_element
  "<" @punctuation.bracket
  name: (component_name) @type
  "/>" @punctuation.bracket)

(component_closing_tag
  "</" @punctuation.bracket
  name: (component_name) @type
  ">" @punctuation.bracket)

; ==================== ATTRIBUTES ====================
; Regular attribute names and values
(regular_attribute
  name: (attribute_name) @attribute)

(regular_attribute
  value: (string) @string)

(regular_attribute
  value: (identifier) @variable)

(regular_attribute
  value: (number) @number)

; Event handlers: on:click={handler}
(event_handler
  "on" @keyword)

(event_handler
  ":" @punctuation.delimiter)

(event_handler
  event: (identifier) @function.method)

(event_handler
  "=" @operator)

(event_handler
  handler: (expression) @expression)

; Directives: bind:value={state}, use:action={params}
(directive_attribute
  directive: (identifier) @keyword)

(directive_attribute
  ":" @punctuation.delimiter)

(directive_attribute
  name: (identifier) @property)

(directive_attribute
  "=" @operator)

(directive_attribute
  value: (expression) @expression)

(directive_attribute
  value: (string) @string)

; Ref attributes: ref={elementRef}
(ref_attribute
  "ref" @keyword)

(ref_attribute
  "=" @operator)

; Import attributes: import="/path/to/component"
(import_attribute
  "import" @keyword)

(import_attribute
  "=" @operator)

(import_attribute
  path: (string) @string.special)

; Binding: bind:value={state}
(binding
  "bind" @keyword)

(binding
  ":" @punctuation.delimiter)

(binding
  property: (identifier) @property)

(binding
  "=" @operator)

(binding
  value: (expression) @expression)

; ==================== EXPRESSIONS ====================
; Expression braces and content
(expression
  "{" @punctuation.bracket)

(expression
  "}" @punctuation.bracket)

(expression
  content: (expression_content) @expression)

; ==================== CONTROL FLOW ====================
; If statements
(if_statement
  condition: (expression_content) @expression)

; Elif blocks
(else_if_block
  condition: (expression_content) @expression)

; Each loops
(each_statement
  item: (identifier) @variable)

(each_statement
  index: (identifier) @variable.builtin)

(each_statement
  key: (expression_content) @expression)

(each_statement
  list: (expression_content) @expression)

; Await blocks
(await_statement
  promise: (expression_content) @expression)

(then_block
  value: (identifier) @variable)

(catch_block
  error: (identifier) @variable)

; ==================== STRING LITERALS ====================
(string) @string

; ==================== NUMBER LITERALS ====================
(number) @number

; ==================== IDENTIFIERS ====================
(identifier) @variable

; ==================== COMMENTS ====================
(comment) @comment

; ==================== OPERATORS & PUNCTUATION ====================
"|" @operator
"=" @operator
"," @punctuation.delimiter
"{" @punctuation.bracket
"}" @punctuation.bracket
"<" @punctuation.bracket
">" @punctuation.bracket
"</" @punctuation.bracket
"/>" @punctuation.bracket
":" @punctuation.delimiter
"(" @punctuation.bracket
")" @punctuation.bracket

; ==================== ERROR HIGHLIGHTING ====================
(ERROR) @error
