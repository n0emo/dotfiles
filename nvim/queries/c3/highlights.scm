; C3 0.8; adapted from c3lang/tree-sitter-c3 (MIT).
; This is a replacement query, not an extension of nvim-treesitter's queries.
; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "[<"
  ">]"
] @punctuation.bracket

[
  ";"
  ","
  ":"
  "::"
] @punctuation.delimiter

; Constant
[
  (const_ident)
  (ct_const_ident)
] @constant

[
  "true"
  "false"
] @boolean

"null" @constant.builtin

; Variable
[
  (ident)
  (ct_ident)
  (hash_ident)
] @variable

; 1) Member
(field_expr
  field: (access_ident
    (ident) @variable.member))

(struct_member_declaration
  (ident) @variable.member)

(struct_member_declaration
  (identifier_list
    (ident) @variable.member))

(bitstruct_member_declaration
  (ident) @variable.member)

(initializer_list
  (initializer_element
    (param_path
      (param_path_element
        (access_ident
          (ident) @variable.member)))))

; 2) Parameter
(param
  name: (_) @variable.parameter)

(trailing_block_param
  (at_ident) @variable.parameter)

(call_arg_list
  (call_arg
    name: (_) @variable.parameter))

(enum_param
  (ident) @variable.parameter)

; Keyword (from `c3c --list-keywords`)
[
  "alias"
  "asm"
  "attrdef"
  "attrmacro"
  "catch"
  "defer"
  "try"
  "var"
] @keyword

[
  "$assert"
  "$case"
  "$default"
  "$defined"
  "$echo"
  "$else"
  "$embed"
  "$endfor"
  "$endforeach"
  "$endif"
  "$endswitch"
  "$eval"
  "$error"
  "$exec"
  "$expand"
  "$feature"
  "$feat"
  "$for"
  "$foreach"
  "$if"
  "$include"
  "$reflect"
  "$stringify"
  "$switch"
  "$Typefrom"
  "$Typeof"
  "$vaarg"
] @keyword.directive

"assert" @keyword.debug

"fn" @keyword.function

"macro" @keyword.function

"return" @keyword.return

[
  "import"
  "module"
] @keyword.import

[
  "bitstruct"
  "enum"
  "excuse"
  "faultdef"
  "faultset"
  "interface"
  "struct"
  "typedef"
  "distinct"
  "union"
  "constdef"
  "constset"
  "cenum"
] @keyword.type

[
  "case"
  "default"
  "else"
  "if"
  "nextcase"
  "switch"
] @keyword.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "foreach_r"
  "while"
] @keyword.repeat

[
  "const"
  "extern"
  "inline"
  "static"
  "tlocal"
] @keyword.modifier

; Operator (from `c3c --list-operators`)
[
  "&"
  "!"
  "~"
  "|"
  "^"
  "="
  ">"
  "/"
  "."
  "<"
  "-"
  "%"
  "+"
  "?"
  "*"
  "&&"
  "!!"
  "&="
  "|="
  "^="
  "/="
  ".."
  "?:"
  "=="
  ">="
  "=>"
  "<="
  "-="
  "--"
  "%="
  "*="
  "!="
  "||"
  "+="
  "++"
  "??"
  "<<"
  ">>"
  "..."
  "<<="
  ">>="
  "&&&"
  "+++"
  "|||"
  "???"
  "+++="
] @operator

(range_expr
  ":" @operator)

(foreach_cond
  ":" @operator)

(ct_foreach_cond
  ":" @operator)

(ternary_expr
  [
    "?"
    "???"
    ":"
  ] @keyword.conditional.ternary)

(elvis_orelse_expr
  [
    "?:"
    "??"
  ] @keyword.conditional.ternary)

; Literal
(integer_literal) @number

(real_literal) @number.float

(char_literal) @character

(bytes_literal) @number

; String
(string_literal) @string

(raw_string_literal) @string

; Escape Sequence
(escape_sequence) @string.escape

; Builtin (constants)
(builtin_const) @constant.builtin

; Current c3c --list-type-properties. A user-defined static method must not
; become a builtin just because it is accessed through a type.
(type_access_expr
  field: (access_ident
    (ident) @variable.builtin
    (#any-of? @variable.builtin
      "alignment" "from_ordinal" "generic_args" "generic_qname" "has_equals"
      "is_ordered" "is_anonymous" "is_nested" "is_substruct" "is_generic"
      "len" "lookup_field" "max" "min" "members" "methods" "nan" "inf"
      "inner" "kind" "names" "name" "cname" "qname" "param_struct"
      "params" "parent" "returns" "size" "get_tag" "has_tag" "tags"
      "values" "typeid")))

"lengthof" @keyword.operator

; Label
[
  (label)
  (label_target)
] @label

; Module
(module_resolution
  (ident) @module)

(module_declaration
  (path_ident
    (ident) @module))

(import_path
  (path_ident
    (ident) @module))

; Attribute
(attribute
  name: (at_ident) @attribute)

(at_type_ident) @attribute

(call_inline_attributes
  (at_ident) @attribute)

(type_suffix
  (at_ident) @attribute)

(asm_block_stmt
  (at_ident) @attribute)

; Type
[
  (type_ident)
  (ct_type_ident)
] @type

(base_type_name) @type.builtin

; Function Definition
(func_header
  name: (_) @function)

(func_header
  method_type: (_)
  name: (_) @function.method)

(macro_header
  name: (_) @function.macro)

; Function Call
(call_expr
  function: (ident_expr
    [
      (ident)
      (at_ident)
    ] @function.call))

(call_expr
  function: (trailing_generic_expr
    argument: (ident_expr
      [
        (ident)
        (at_ident)
      ] @function.call)))

; Method call
(call_expr
  function: (field_expr
    field: (access_ident
      [
        (ident)
        (at_ident)
      ] @function.method.call)))

; Method on type
(call_expr
  function: (type_access_expr
    field: (access_ident
      [
        (ident)
        (at_ident)
      ] @function.method.call)))

; Builtin call
(call_expr
  function: (builtin) @function.builtin)

; Generic methods need the same captures as ordinary methods.
(call_expr
  function: (trailing_generic_expr
    argument: (field_expr
      field: (access_ident
        (ident) @function.method.call))))

(call_expr
  function: (trailing_generic_expr
    argument: (type_access_expr
      field: (access_ident
        (ident) @function.method.call))))

; Macro calls retain their identity (and color) in all call forms. Attributes
; use the same @name lexical form but have their own structural capture.
(call_expr
  function: (ident_expr (at_ident) @function.macro))

(call_expr
  function: (field_expr
    field: (access_ident (at_ident) @function.macro)))

(call_expr
  function: (type_access_expr
    field: (access_ident (at_ident) @function.macro)))

(call_expr
  function: (trailing_generic_expr
    argument: (ident_expr (at_ident) @function.macro)))

(call_expr
  function: (trailing_generic_expr
    argument: (field_expr
      field: (access_ident (at_ident) @function.macro))))

(call_expr
  function: (trailing_generic_expr
    argument: (type_access_expr
      field: (access_ident (at_ident) @function.macro))))

; Intrinsics can also be passed as values without immediately calling them.
(builtin) @function.builtin

; Asm
(asm_instr
  [
    (ident)
    "int"
  ] @function.builtin)

(asm_expr
  [
    (ct_ident)
    (ct_const_ident)
  ] @variable.builtin)

; Comment
[
  (line_comment)
  (block_comment)
] @comment @spell

(doc_comment) @comment.documentation

(doc_comment_text) @spell

(doc_comment_contract
  name: (_) @attribute)

(doc_comment_contract_descriptor) @attribute

(doc_comment_require_parameter) @variable.parameter

(doc_comment_contract
  parameter: [
    (ident)
    (ct_ident)
    (hash_ident)
  ] @variable.parameter
  (#set! priority 110))

(doc_comment_contract
  [
    ":"
    "?"
  ] @comment.documentation
  (#set! priority 110))

(doc_comment_contract
  description: (_) @comment.documentation
  (#set! priority 110))
