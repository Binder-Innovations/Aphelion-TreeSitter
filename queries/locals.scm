; ==================== SCRIPT BLOCK SCOPE ====================
; Script blocks create a scope for variables
(script_block) @local.scope

; ==================== EACH LOOP SCOPE ====================
; Each loops create a scope with item and index variables
(each_statement) @local.scope

; Define loop variables
(each_statement
  item: (identifier) @local.definition)

(each_statement
  index: (identifier) @local.definition)

; ==================== IF STATEMENT SCOPE ====================
; If statements create a scope
(if_statement) @local.scope

(else_if_block) @local.scope

(else_block) @local.scope

; ==================== AWAIT BLOCK SCOPE ====================
; Await blocks create a scope
(await_statement) @local.scope

; Define variables in then/catch blocks
(then_block
  value: (identifier) @local.definition)

(catch_block
  error: (identifier) @local.definition)

; ==================== VARIABLE REFERENCES ====================
; References to identifiers in expressions
(expression
  (expression_content) @local.reference)

; References in conditions
(if_statement
  condition: (expression_content) @local.reference)

(else_if_block
  condition: (expression_content) @local.reference)

; References in each loops
(each_statement
  list: (expression_content) @local.reference)

(each_statement
  key: (expression_content) @local.reference)

; References in await promises
(await_statement
  promise: (expression_content) @local.reference)

; ==================== EVENT HANDLER REFERENCES ====================
; Variables referenced in event handlers
(event_handler
  handler: (expression
    (expression_content) @local.reference))

; ==================== DIRECTIVE REFERENCES ====================
; Variables referenced in directives
(directive_attribute
  value: (expression
    (expression_content) @local.reference))

; ==================== BINDING REFERENCES ====================
; Variables referenced in bindings
(binding
  value: (expression
    (expression_content) @local.reference))

; ==================== REF ATTRIBUTE REFERENCES ====================
; Variables referenced in ref attributes
(ref_attribute
  (expression
    (expression_content) @local.reference))

; ==================== REGULAR ATTRIBUTE REFERENCES ====================
; Variables referenced in attribute values
(regular_attribute
  value: (expression
    (expression_content) @local.reference))

; ==================== IDENTIFIER REFERENCES ====================
; Generic identifier references in attributes
(regular_attribute
  value: (identifier) @local.reference)

; ==================== COMPONENT PROP REFERENCES ====================
; Variables passed to components
(component_opening_tag
  (attribute
    (regular_attribute
      value: (expression
        (expression_content) @local.reference))))

(component_opening_tag
  (attribute
    (regular_attribute
      value: (identifier) @local.reference)))

; ==================== COMPONENT SCOPE ====================
; Components don't necessarily create their own scope in templates
; (they do in their own files, handled by script blocks)
