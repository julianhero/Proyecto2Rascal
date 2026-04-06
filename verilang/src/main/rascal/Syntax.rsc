module Syntax

layout Layout = WhitespaceAndComment* !>> [\ \t\n\r];
lexical WhitespaceAndComment
  = [\ \t\n\r]
  | @category="Comment" "//" ![\n]* $
  ;

start syntax Module
  = verilangModule: 'defmodule' Id name ImportList imports ComponentList components 'end'
  ;

syntax ImportList
  = importList: ImportDecl* imports
  ;

syntax ImportDecl
  = importDecl: 'using' Id name
  ;

syntax ComponentList
  = componentList: Component* components
  ;

syntax Component
  = spaceComp:      SpaceDecl      spaceDecl
  | operatorComp:   OperatorDecl   operatorDecl
  | expressionComp: ExpressionDecl expressionDecl
  | equationComp:   EquationDecl   equationDecl
  | relationComp:   RelationDecl   relationDecl
  | ruleComp:       RuleDecl       ruleDecl
  | varComp:        VarDecl        varDecl
  ;

syntax SpaceDecl
  = spaceDecl:    'defspace' Id name 'end'
  | spaceSubDecl: 'defspace' Id name "\<" Id parent 'end'
  ;

syntax OperatorDecl
  = operatorDecl: 'defoperator' Id name ':' TypeExpr typeExpr 'end'
  ;

syntax TypeExpr
  = typeExpr: Id domain TypeExprTail* tail
  ;

syntax TypeExprTail
  = typeExprTail: "-\>" Id codomain
  ;

syntax VarDecl
  = varDecl: 'defvar' VarBinding first (',' VarBinding)* rest 'end'
  ;

syntax VarBinding
  = varBinding: Id name ':' Id domain
  ;

syntax EquationDecl
  = equationDecl: 'defequation' OperatorApp lhs '=' OperatorApp rhs 'end'
  ;

syntax RelationDecl
  = relationDecl: 'defrelation' Id name ':' TypeExpr typeExpr 'end'
  ;

syntax RuleDecl
  = ruleDecl: 'defrule' OperatorApp lhs "-\>" OperatorApp rhs 'end'
  ;

syntax OperatorApp
  = operatorApp: '(' Id operator Arg* args ')'
  ;

syntax Arg
  = argApp: OperatorApp nested
  | argId:  Id name
  ;

syntax ExpressionDecl
  = expressionDecl:         'defexpression' Expr expr 'end'
  | expressionDeclWithAttr: 'defexpression' Expr expr AttrList attrs 'end'
  ;

syntax Expr
  = quantifiedExpr: Quantifier quantifier Id variable '.' Expr body
  | infixExpr:      SimpleExpr lhs InfixOp op SimpleExpr rhs
  | simpleExpr:     SimpleExpr simpleExpr
  ;

syntax Quantifier
  = forallQ: 'forall'
  | existsQ: 'exists'
  ;

syntax SimpleExpr
  = parenExpr: '(' Expr expr ')'
  | appExpr:   OperatorApp operatorApp
  | idExpr:    Id name
  ;

syntax InfixOp
  = andOp:  'and'
  | orOp:   'or'
  | negOp:  'neg'
  | eqOp:   '='
  | ltOp:   "\<"
  | gtOp:   "\>"
  | leOp:   "\<="
  | geOp:   "\>="
  | neOp:   "\<\>"
  | implOp: "=\>"
  | addOp:  '+'
  | subOp:  '-'
  | mulOp:  '*'
  | divOp:  '/'
  | powOp:  '**'
  | modOp:  '%'
  | inOp:   'in'
  ;

syntax AttrList
  = attrList: '[' AttrItem+ items ']'
  ;

syntax AttrItem
  = attrItemSimple: Id name
  | attrItemValued: Id name ':' Id value
  ;

lexical Id
  = @category="Identifier"
    ([a-zA-Z] [a-zA-Z0-9\-]* !>> [a-zA-Z0-9\-]) \ Reserved
  ;

keyword Reserved
  = 'defmodule' | 'using'   | 'defspace'  | 'defoperator'
  | 'defexpression' | 'defequation' | 'defrelation'
  | 'defrule'   | 'defvar'  | 'forall'    | 'exists'
  | 'defer'     | 'end'     | 'in'        | 'and'
  | 'or'        | 'neg'
  ;
