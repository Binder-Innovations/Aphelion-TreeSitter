; ==================== SCRIPT BLOCKS ====================
; Indent content inside script blocks
(script_block
  "<script" @indent
  (script_content))

(script_block
  "</script>" @dedent)

; ==================== TEMPLATE LOGIC - IF STATEMENTS ====================
; Indent after {#if
(if_statement
  "{#if" @indent)

; Dedent before {:elif
(else_if_block
  "{:elif" @dedent)

; Re-indent after {:elif
(else_if_block
  "{:elif" @indent)

; Dedent before {:else}
(else_block
  "{:else}" @dedent)

; Re-indent after {:else}
(else_block
  "{:else}" @indent)

; Dedent before {/if}
(if_statement
  "{/if}" @dedent)

; ==================== TEMPLATE LOGIC - EACH LOOPS ====================
; Indent after {#each
(each_statement
  "{#each" @indent)

; Dedent before {/each}
(each_statement
  "{/each}" @dedent)

; ==================== TEMPLATE LOGIC - AWAIT BLOCKS ====================
; Indent after {#await
(await_statement
  "{#await" @indent)

; Dedent before {:then}
(then_block
  "{:then" @dedent)

; Re-indent after {:then}
(then_block
  "{:then" @indent)

; Dedent before {:catch}
(catch_block
  "{:catch" @dedent)

; Re-indent after {:catch}
(catch_block
  "{:catch" @indent)

; Dedent before {/await}
(await_statement
  "{/await}" @dedent)

; ==================== HTML ELEMENTS ====================
; Indent after opening element tag
(opening_tag
  ">" @indent)

; Dedent before closing element tag
(closing_tag
  "</" @dedent)

; ==================== COMPONENTS ====================
; Indent after component opening tag (if not self-closing)
(component_opening_tag
  ">" @indent)

; Dedent before component closing
(component_closing_tag
  "</" @dedent)

; ==================== SLOT ELEMENTS ====================
; Indent after slot opening
(slot
  ">" @indent)
