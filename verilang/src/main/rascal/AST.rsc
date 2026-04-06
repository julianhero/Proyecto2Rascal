module AST

data VeriModule
  = verilangModule(str name, list[ImportDecl] imports, list[Component] components)
  ;

data ImportDecl
  = importDecl(str name)
  ;

data Component
  = spaceComp(SpaceDecl spaceDecl)
  | operatorComp(OperatorDecl operatorDecl)
  | expressionComp(ExpressionDecl expressionDecl)
  | equationComp(EquationDecl equationDecl)
  | relationComp(RelationDecl relationDecl)
  | ruleComp(RuleDecl ruleDecl)
  | varComp(VarDecl varDecl)
  ;

data SpaceDecl
  = spaceDecl(str name)
  | spaceSubDecl(str name, str parent)
  ;

data OperatorDecl
  = operatorDecl(str name, list[str] typeChain)
  ;

data VarDecl
  = varDecl(list[VarBinding] bindings)
  ;

data VarBinding
  = varBinding(str name, str domain)
  ;

data EquationDecl
  = equationDecl(OperatorApp lhs, OperatorApp rhs)
  ;

data RelationDecl
  = relationDecl(str name, list[str] typeChain)
  ;

data RuleDecl
  = ruleDecl(OperatorApp lhs, OperatorApp rhs)
  ;

data OperatorApp
  = operatorApp(str operator, list[Arg] args)
  ;

data Arg
  = argApp(OperatorApp nested)
  | argId(str name)
  ;

data ExpressionDecl
  = expressionDecl(Expr expr)
  | expressionDeclWithAttr(Expr expr, list[AttrItem] attrs)
  ;

data Expr
  = quantifiedExpr(Quantifier quantifier, str variable, Expr body)
  | infixExpr(SimpleExpr lhs, InfixOp op, SimpleExpr rhs)
  | simpleExpr(SimpleExpr s)
  ;

data Quantifier
  = forallQ()
  | existsQ()
  ;

data SimpleExpr
  = parenExpr(Expr expr)
  | appExpr(OperatorApp operatorApp)
  | idExpr(str name)
  ;

data InfixOp
  = andOp()
  | orOp()
  | negOp()
  | eqOp()
  | ltOp()
  | gtOp()
  | leOp()
  | geOp()
  | neOp()
  | implOp()
  | addOp()
  | subOp()
  | mulOp()
  | divOp()
  | powOp()
  | modOp()
  | inOp()
  ;

data AttrItem
  = attrItemSimple(str name)
  | attrItemValued(str name, str val)
  ;
