; What Go to Symbol lists, and where Go to Definition goes, when csharp-ls
; isn't running. Each definition captures the whole thing as
; @definition.<kind> and its name as @name; @reference marks names that may
; refer to one.

(namespace_declaration
  name: (_) @name) @definition.namespace
(file_scoped_namespace_declaration
  name: (_) @name) @definition.namespace

(class_declaration
  name: (identifier) @name) @definition.class
(record_declaration
  name: (identifier) @name) @definition.class
(struct_declaration
  name: (identifier) @name) @definition.struct
(interface_declaration
  name: (identifier) @name) @definition.interface
(enum_declaration
  name: (identifier) @name) @definition.enum
(delegate_declaration
  name: (identifier) @name) @definition.function

(enum_member_declaration
  name: (identifier) @name) @definition.enumMember
(method_declaration
  name: (identifier) @name) @definition.method
(constructor_declaration
  name: (identifier) @name) @definition.constructor
(destructor_declaration
  name: (identifier) @name) @definition.method
(operator_declaration
  operator: _ @name) @definition.operator
(property_declaration
  name: (identifier) @name) @definition.property
(event_declaration
  name: (identifier) @name) @definition.event
(event_field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @name))) @definition.event
(field_declaration
  (variable_declaration
    (variable_declarator
      name: (identifier) @name))) @definition.field
(local_function_statement
  name: (identifier) @name) @definition.function

; Names in types refer to types.
(_
  type: (identifier) @reference.class)
(base_list
  (identifier) @reference.class)
(identifier) @reference
