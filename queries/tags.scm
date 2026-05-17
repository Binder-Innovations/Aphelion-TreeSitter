; ==================== SCRIPT BLOCKS ====================
; Script blocks are tagged as functions with their execution context
(script_block
  (attribute
    (regular_attribute
      name: (attribute_name) @_attr
      (#eq? @_attr "execution")
      value: (identifier) @kind))
  "<script" @start) @symbol
  name: @kind

; Generic script block tag
(script_block) @symbol
  name: "script"
  kind: "Function"

; ==================== COMPONENTS ====================
; Components are tagged as classes/types
(component_opening_tag
  name: (component_name) @name) @symbol
  kind: "Class"

; ==================== ELEMENTS WITH ID ====================
; HTML elements with id attributes are tagged for navigation
(opening_tag
  name: (tag_name) @name
  (attribute
    (regular_attribute
      name: (attribute_name) @_attr
      (#eq? @_attr "id")
      value: (string)))) @symbol
  name: @name
  kind: "Variable"

; ==================== TEMPLATE CONTROL FLOW ====================
; If statements
(if_statement) @symbol
  name: "if"
  kind: "Block"

; Each loops
(each_statement
  item: (identifier) @item) @symbol
  name: @item
  kind: "Block"

; Await blocks
(await_statement) @symbol
  name: "await"
  kind: "Block"

; ==================== EVENT HANDLERS ====================
; Event handlers as methods
(event_handler
  event: (identifier) @event) @symbol
  name: @event
  kind: "Method"

; ==================== BINDINGS & REFS ====================
; Binding directives
(binding
  property: (identifier) @prop) @symbol
  name: @prop
  kind: "Property"

; Ref attributes
(ref_attribute) @symbol
  name: "ref"
  kind: "Variable"

; ==================== IMPORTS ====================
; Import statements in attributes
(import_attribute
  path: (string)) @symbol
  name: "import"
  kind: "Module"

; ==================== SLOT ELEMENTS ====================
; Slot elements for component composition
(slot) @symbol
  name: "slot"
  kind: "Block"
