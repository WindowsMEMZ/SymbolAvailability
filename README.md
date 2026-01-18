# SymbolAvailability

This package allows you to use SF Symbols safely.
It adds availability annotations to each symbols
so that you must use `if #available` to check availability
before using symbols.

The symbols list are **generated locally**,
that means you don't need to update this package
when new SF Symbols are released.
All you need to do is upgrade your macOS,
and build this package again.
