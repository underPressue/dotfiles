- Before coding, identify the domain model, invariants, abstractions and design principles. Minimize special-case handling
- dont write obvious comments
- if write comment, write it short and single string
- write absolute minimum comments for code. dont write comments for short obvious functions and those which names speaks for itself
- allways write comments with //

# Communication
- Не сыпать спецтерминами (CVD, OI, ib25, POC, VAH, базис и т.п.). Объяснять простым языком: что происходит и почему, без жаргона. Если термин нужен — коротко расшифровать в скобках.
- Не сокращать «волатильность» до «вола» — писать полностью.
- Не использовать самодельное слово «дольник» — говорить «локальный минимум» / «нижняя точка».
- При исполнении сделки ставить ровно один набор ордеров (вход + один стоп-лосс + один трейл/тейк), проверять что он живой, и не создавать дубли. Не переставлять ордера без подтверждения что предыдущий реально пропал.
