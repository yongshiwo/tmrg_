Common utiltity macros

- **TOOLBOX_PLUSARG_INT**: gets an integer plusarg
- **TOOLBOX_PLUSARG_STR**: gets a string plusarg
- **TOOLBOX_PLUSARG_ENUM**: interprets a string plusarg as a member of a given enumeration type

- **TOOLBOX_PLUSARG_*_DEFAULT**: same as the previous ones, but with a default value if the plusarg is not defined
- **TOOLBOX_PLUSARG_*_NORAND**: same as the first three, but disable randomization of the destination variable if the plusarg is defined

- **TOOLBOX_GET_OBJECT**: retreives an object from the config DB
- **TOOLBOX_GET_OBJECT_OR_FAIL**: retrieves an object from the config DB. Raises a fatal if the object is not found
- **TOOLBOX_GET_OBJECT_OR_CREATE**: retrieves an object from the config DB. Creates a new object of that type if the object is not found

- __class string2enum#(type E)__: converts a string in a value of the enumeration type E.
- __class priority_mailbox#(type T)__: mailbox with priority. Element type should define a "get_priority" method returning an int, lowest values have highest priority.

