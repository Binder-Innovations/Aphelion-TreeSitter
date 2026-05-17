; ==================== SCRIPT BLOCKS ====================
; Fold entire script blocks
(script_block
  "<script" @fold.begin
  "</script>" @fold.end)

; ==================== HTML ELEMENTS ====================
; Fold multi-line elements with children
(opening_tag
  ">" @fold.begin)

(closing_tag
  "</" @fold.end)

; ==================== COMPONENTS ====================
; Fold component elements with children
(component_opening_tag
  ">" @fold.begin)

(component_closing_tag
  "</" @fold.end)

; ==================== TEMPLATE LOGIC - IF STATEMENTS ====================
; Fold if statements with their conditions and body
(if_statement
  "{#if" @fold.begin
  "{/if}" @fold.end)

; Fold elif blocks
(else_if_block
  "{:elif" @fold.begin)

; Fold else blocks
(else_block
  "{:else}" @fold.begin)

; ==================== TEMPLATE LOGIC - EACH LOOPS ====================
; Fold each loop blocks
(each_statement
  "{#each" @fold.begin
  "{/each}" @fold.end)

; ==================== TEMPLATE LOGIC - AWAIT BLOCKS ====================
; Fold await blocks
(await_statement
  "{#await" @fold.begin
  "{/await}" @fold.end)

; Fold then blocks
(then_block
  "{:then" @fold.begin)

; Fold catch blocks
(catch_block
  "{:catch" @fold.begin)

; ==================== SLOT ELEMENTS ====================
; Fold slot elements
(slot
  ">" @fold.begin)

; ==================== COMMENTS ====================
; Fold multi-line comments
(comment) @fold
