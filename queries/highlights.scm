; Highlighting, adapted from tree-sitter-c-sharp 0.24.0 queries/highlights.scm.
; For the same node the earlier pattern wins, so the specific patterns come
; before the general ones. MIT licensed: see the LICENSE file in ../grammars.

; Comments

(comment) @comment

; Literals

[
  (integer_literal)
  (real_literal)
] @number

[
  (character_literal)
  (string_literal)
  (raw_string_literal)
  (verbatim_string_literal)
] @string

; An interpolated string's text, not the expressions in it.
(interpolated_string_expression
  [
    (interpolation_start)
    (interpolation_quote)
    (string_content)
  ] @string)

(escape_sequence) @string.escape

[
  (boolean_literal)
  (null_literal)
] @constant.builtin

; Keywords

((invocation_expression
  function: (identifier) @keyword)
 (#eq? @keyword "nameof"))

[
  (modifier)
  (implicit_type)
] @keyword

(discard) @variable.builtin

[
  "__makeref"
  "__reftype"
  "__refvalue"
  "add"
  "alias"
  "and"
  "annotations"
  "as"
  "ascending"
  "assembly"
  "async"
  "await"
  "base"
  "break"
  "by"
  "case"
  "catch"
  "checked"
  "checksum"
  "class"
  "const"
  "continue"
  "default"
  "delegate"
  "descending"
  "disable"
  "do"
  "else"
  "enable"
  "enum"
  "equals"
  "event"
  "explicit"
  "extension"
  "extern"
  "field"
  "file"
  "finally"
  "fixed"
  "for"
  "foreach"
  "from"
  "get"
  "global"
  "goto"
  "group"
  "hidden"
  "if"
  "implicit"
  "in"
  "init"
  "interface"
  "into"
  "is"
  "join"
  "let"
  "lock"
  "managed"
  "method"
  "module"
  "namespace"
  "new"
  "not"
  "notnull"
  "on"
  "operator"
  "or"
  "orderby"
  "out"
  "param"
  "params"
  "property"
  "record"
  "ref"
  "remove"
  "restore"
  "return"
  "scoped"
  "select"
  "set"
  "sizeof"
  "stackalloc"
  "static"
  "struct"
  "switch"
  "this"
  "throw"
  "try"
  "type"
  "typeof"
  "typevar"
  "unchecked"
  "unmanaged"
  "unsafe"
  "using"
  "var"
  "warning"
  "warnings"
  "when"
  "where"
  "while"
  "with"
  "yield"
] @keyword

; Preprocessor directives, and file-based apps' (#!, #:package Name@1.0)

[
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#endregion"
  "#error"
  "#if"
  "#line"
  "#nullable"
  "#pragma"
  "#region"
  "#undef"
  "#warning"
] @keyword

(preproc_if
  condition: (identifier) @constant)
(preproc_elif
  condition: (identifier) @constant)
(preproc_define
  (preproc_arg) @constant)
(preproc_undef
  (preproc_arg) @constant)
[
  (preproc_region)
  (preproc_endregion)
] @comment

(shebang_directive) @comment
(ignored_directive
  "#:" @keyword)
(directive_kind) @keyword
(directive_value) @string

; Namespaces

(namespace_declaration
  name: (_) @module)
(file_scoped_namespace_declaration
  name: (_) @module)
(using_directive
  (identifier) @module)
(using_directive
  (qualified_name) @module)
(extern_alias_directive
  (identifier) @module)

; Attributes

(attribute
  name: (identifier) @attribute)
(attribute
  name: (qualified_name
    name: (identifier) @attribute))

; Calls: method_name(), Type.Method(), x?.Method(), Method<T>()

(invocation_expression
  function: (identifier) @function)
(invocation_expression
  function: (generic_name
    (identifier) @function))
(invocation_expression
  function: (member_access_expression
    name: (identifier) @function.method))
(invocation_expression
  function: (member_access_expression
    name: (generic_name
      (identifier) @function.method)))
(invocation_expression
  function: (conditional_access_expression
    (member_binding_expression
      name: (identifier) @function.method)))

; Declarations

[
  (class_declaration
    name: (identifier) @type)
  (record_declaration
    name: (identifier) @type)
  (struct_declaration
    name: (identifier) @type)
  (interface_declaration
    name: (identifier) @type)
  (enum_declaration
    name: (identifier) @type)
  (delegate_declaration
    name: (identifier) @type)
  (type_parameter
    name: (identifier) @type)
]

(method_declaration
  name: (identifier) @function.method)
(local_function_statement
  name: (identifier) @function)
(constructor_declaration
  name: (identifier) @constructor)
(destructor_declaration
  name: (identifier) @constructor)

(enum_member_declaration
  name: (identifier) @constant)
(property_declaration
  name: (identifier) @property)
(event_declaration
  name: (identifier) @property)
(field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @property)))
(event_field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @property)))

; Labels

(labeled_statement
  (identifier) @label)
(goto_statement
  (identifier) @label)

; Types

(predefined_type) @type.builtin

(_
  type: (identifier) @type)
(_
  returns: (identifier) @type)
(_
  type: (qualified_name
    name: (identifier) @type))
(_
  returns: (qualified_name
    name: (identifier) @type))
(generic_name
  (identifier) @type)
(type_argument_list
  (identifier) @type)
(base_list
  (identifier) @type)
(base_list
  (qualified_name
    name: (identifier) @type))
(type_parameter_constraints_clause
  (identifier) @type)
(as_expression
  right: (identifier) @type)
(is_expression
  right: (identifier) @type)

; Member access: object.Property, x?.Property

(member_access_expression
  name: (identifier) @property)
(member_binding_expression
  name: (identifier) @property)
(initializer_expression
  (assignment_expression
    left: (identifier) @property))

; Punctuation and operators

(type_argument_list
  [
    "<"
    ">"
  ] @punctuation.bracket)
(type_parameter_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  (interpolation_brace)
] @punctuation.bracket

[
  ";"
  "."
  ","
  ":"
  "::"
] @punctuation.delimiter

[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator
