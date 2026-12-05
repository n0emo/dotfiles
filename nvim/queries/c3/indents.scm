; C3 0.8. Replaces the bundled query; do not add `; extends`.
; Delimited bodies own their indentation, including Allman-style braces.
[
  (compound_stmt)
  (initializer_list)
  (struct_body)
  (bitstruct_body)
  (enum_body)
  (excuse_body)
  (interface_body)
  (switch_body)
  (generic_arg_list)
  (ct_if_stmt)
  (ct_for_stmt)
  (ct_foreach_stmt)
  (ct_switch_stmt)
] @indent.begin

([
  (case_stmt)
  (default_stmt)
  (ct_case_stmt)
] @indent.begin
  (#set! indent.immediate 1))

; A statement on the next line needs one level even without braces.
; Use native predicates: kind-eq? depends on a separately loaded plugin script,
; and a missing handler makes indentexpr silently return no indentation.
([
  (if_stmt body: (_) @_body)
  (for_stmt body: (_) @_body)
  (foreach_stmt body: (_) @_body)
  (while_stmt body: (_) @_body)
] @indent.begin
  (#not-lua-match? @_body "^%{"))

((defer_stmt (_) @_body .) @indent.begin
  (#not-lua-match? @_body "^%{"))

; Capture the expression/declaration, not its statement wrapper. Otherwise an
; unrelated later parse error can indent a finished single-line statement.
(expr_stmt (_) @indent.begin)
(declaration_stmt (_) @indent.begin)
(var_stmt (_) @indent.begin)
(return_stmt (_) @indent.begin)
(global_declaration
  [
    (declaration)
    (const_declaration)
  ] @indent.begin)

; While typing `int value =` there is no declaration node yet. Capture the
; assignment token, not ERROR: tree-sitter recovery patterns can match a much
; larger error node even when its children do not match the whole pattern.
((ERROR "=" @indent.begin)
  (#set! indent.immediate 1))

; A new body before other declarations may remain an ERROR until '}' is
; typed. Its opening brace still starts one indentation level on the next line.
((ERROR "{" @indent.begin)
  (#set! indent.immediate 1))

[
  (alias_declaration)
  (typedef_declaration)
  (attrdef_declaration)
  (implies_body)
] @indent.begin

; The braced `excuse { ... }` form is indented by excuse_body instead.
(faultdef_declaration ";") @indent.begin

; Stop carrying a continuation indent onto the next blank line.
";" @indent.end

[
  ")"
  "]"
  ">]"
  "}"
  "$endfor"
  "$endforeach"
  "$endswitch"
  "$endif"
] @indent.branch @indent.end

"$else" @indent.branch

; Align under the first argument when it follows '('; otherwise use one
; shiftwidth. Attribute *arguments* are distinct from attrmacro parameters.
; A complete single-line list cannot need alignment. Exclude it so error
; recovery cannot promote its alignment onto an unfinished function body.
([
  (func_param_list)
  (macro_param_list)
  (enum_param_list)
  (attribute_param_list)
  (attribute_arg_list)
  (call_arg_list)
  (paren_cond)
  (for_cond)
  (foreach_cond)
  (paren_expr)
] @indent.align
  (#not-lua-match? @indent.align "^[^\n]*%)$")
  (#set! indent.open_delimiter "(")
  (#set! indent.close_delimiter ")"))

((subscript_expr) @indent.align
  (#set! indent.open_delimiter "[")
  (#set! indent.close_delimiter "]"))

((type_suffix
  "[" "]") @indent.align
  (#set! indent.open_delimiter "[")
  (#set! indent.close_delimiter "]"))

((type_suffix
  "[<" ">]") @indent.align
  (#set! indent.open_delimiter "[<")
  (#set! indent.close_delimiter ">]"))

; These forms contain parentheses directly, rather than a call_arg_list.
((ct_expr) @indent.align
  (#set! indent.open_delimiter "(")
  (#set! indent.close_delimiter ")"))

((assert_stmt) @indent.align
  (#set! indent.open_delimiter "(")
  (#set! indent.close_delimiter ")"))

((interface_impl_list) @indent.align
  (#set! indent.open_delimiter "(")
  (#set! indent.close_delimiter ")"))

; Preserve intentional comment and literal content indentation.
[
  (block_comment)
  (doc_comment)
  (raw_string_literal)
  (bytes_literal)
] @indent.auto

(string_literal) @indent.ignore
